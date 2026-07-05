import os
import re
import sys
import mido
import random
import copy

random.seed(42)

def pitch_to_lane(pitch):
    mod = pitch % 12
    if mod == 0: return 1 # C
    if mod == 2: return 2 # D
    if mod == 4: return 3 # E
    if mod == 5: return 4 # F
    return 1 # Fallback

def group_by_time(notes):
    if not notes:
        return []
    sorted_notes = sorted(notes, key=lambda n: n['time'])
    groups = []
    current_time = sorted_notes[0]['time']
    current_group = []
    for note in sorted_notes:
        if abs(note['time'] - current_time) <= 0.001:
            current_group.append(note)
        else:
            groups.append((current_time, current_group))
            current_time = note['time']
            current_group = [note]
    if current_group:
        groups.append((current_time, current_group))
    return groups

def apply_difficulty_4(notes):
    groups = group_by_time(notes)
    result = []
    for (t, group) in groups:
        if len(group) >= 3:
            group = random.sample(group, 2)
        result.extend(group)
    result.sort(key=lambda n: n['time'])
    return result

def apply_difficulty_3(notes):
    groups = group_by_time(notes)
    result = []
    for (t, group) in groups:
        if len(group) >= 2:
            group = [random.choice(group)]
        result.extend(group)
    result.sort(key=lambda n: n['time'])
    return result

def format_notes_lua(notes, indent='\t\t\t\t'):
    lines = []
    for idx, n in enumerate(notes):
        comma = ',' if idx < len(notes) - 1 else ''
        lines.append(f'{indent}{{')
        lines.append(f'{indent}\ttime = {n["time"]},')
        lines.append(f'{indent}\tbeat = {n["beat"]},')
        lines.append(f'{indent}\tlane = {n["lane"]},')
        lines.append(f'{indent}\tnote = {n["note"]},')
        lines.append(f'{indent}\tvelocity = {n["velocity"]}')
        lines.append(f'{indent}}}{comma}')
    return lines

def convert_song(song_key):
    script_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    
    # Mapping song keys to directories and files
    song_configs = {
        'DontCry': {
            'midi': os.path.join(script_dir, "Songs", "Don't Cry", "Don't Cry (d3, g3, b1, k1).mid"),
            'lua': os.path.join(script_dir, "src", "shared", "Modules", "SongData_DontCry.lua")
        },
        'FunUpbeat': {
            'midi': os.path.join(script_dir, "Songs", "Fun Upbeat Energetic Pop Rock", "fun upbeat energetic pop rock.mid"),
            'lua': os.path.join(script_dir, "src", "shared", "Modules", "SongData_FunUpbeat.lua")
        },
        'PusanDR': {
            'midi': os.path.join(script_dir, "pusan_dr.mid"),
            'lua': os.path.join(script_dir, "src", "shared", "Modules", "SongData_PusanDR.lua")
        }
    }
    
    if song_key not in song_configs:
        print(f"Error: Unknown song key '{song_key}'. Choose from: DontCry, FunUpbeat, PusanDR")
        return
        
    config = song_configs[song_key]
    midi_path = config['midi']
    lua_path = config['lua']
    
    if not os.path.exists(midi_path):
        print(f"Error: MIDI file not found at '{midi_path}'")
        return
        
    print(f"Parsing MIDI: {midi_path} ...")
    mid = mido.MidiFile(midi_path)
    
    # Find BPM
    bpm = 120.0
    for track in mid.tracks:
        for msg in track:
            if msg.type == 'set_tempo':
                bpm = mido.tempo2bpm(msg.tempo)
                break
                
    beat_time = 60.0 / bpm
    print(f"Detected BPM: {bpm} (beat_time: {beat_time:.4f}s)")
    
    curr_time = 0.0
    instrument_notes = {
        'Drum': [],
        'Bass': [],
        'Guitar': [],
        'Keyboard': []
    }
    countdown_notes = []
    sync_note_time = None
    
    for msg in mid:
        curr_time += msg.time
        if msg.type == 'note_on' and msg.velocity > 0:
            pitch = msg.note
            t = round(curr_time, 4)
            b = round(t / beat_time, 4)
            v = msg.velocity
            
            # Map based on standard MIDI note numbers
            if pitch in [48, 50, 52, 53]: # DAW: C2 ~ F2 -> Drum
                instrument_notes['Drum'].append({
                    'time': t, 'beat': b, 'lane': pitch_to_lane(pitch), 'note': pitch, 'velocity': v
                })
            elif pitch in [60, 62, 64, 65]: # DAW: C3 ~ F3 -> Bass
                instrument_notes['Bass'].append({
                    'time': t, 'beat': b, 'lane': pitch_to_lane(pitch), 'note': pitch, 'velocity': v
                })
            elif pitch in [72, 74, 76, 77]: # DAW: C4 ~ F4 -> Guitar
                instrument_notes['Guitar'].append({
                    'time': t, 'beat': b, 'lane': pitch_to_lane(pitch), 'note': pitch, 'velocity': v
                })
            elif pitch in [84, 86, 88, 89]: # DAW: C5 ~ F5 -> Keyboard
                instrument_notes['Keyboard'].append({
                    'time': t, 'beat': b, 'lane': pitch_to_lane(pitch), 'note': pitch, 'velocity': v
                })
            elif pitch in [120, 122, 124, 125, 126]: # DAW: c8, d8, e8, f8 -> Countdown
                num_map = {120: 1, 122: 2, 124: 3, 125: 4, 126: 4}
                countdown_notes.append({
                    'time': t, 'note': pitch, 'number': num_map[pitch]
                })
            elif pitch == 127: # DAW: g8 -> Sync Note
                sync_note_time = t
                print(f"Found G8 Audio Sync Note at {t}s")
                
    # Read existing metadata from Lua if it exists
    header_info = {
        'Title': song_key,
        'SoundId': "rbxassetid://",
        'Artist': "Unknown",
        'License': "Unknown",
        'Source': "Unknown",
        'Copyright': "Unknown"
    }
    
    if os.path.exists(lua_path):
        print(f"Reading existing metadata from: {lua_path}")
        with open(lua_path, 'r', encoding='utf-8') as f:
            existing_content = f.read()
            
        def extract_meta(var_name):
            m = re.search(rf'SongData\.{var_name}\s*=\s*"([^"]*)"', existing_content)
            if m:
                return m.group(1)
            return header_info[var_name]
            
        header_info['Title'] = extract_meta('Title')
        header_info['SoundId'] = extract_meta('SoundId')
        header_info['Artist'] = extract_meta('Artist')
        header_info['License'] = extract_meta('License')
        header_info['Source'] = extract_meta('Source')
        header_info['Copyright'] = extract_meta('Copyright')

    # Apply difficulties 5, 4, 3
    d5 = instrument_notes
    d4 = {inst: apply_difficulty_4(copy.deepcopy(notes)) for inst, notes in d5.items()}
    d3 = {inst: apply_difficulty_3(copy.deepcopy(notes)) for inst, notes in d5.items()}
    
    # Generate new Lua contents
    song_lua = []
    song_lua.append("local SongData = {}")
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 기본 설정")
    song_lua.append("-----------------------------------")
    song_lua.append(f'SongData.Title = "{header_info["Title"]}"')
    song_lua.append(f"SongData.BPM = {round(bpm, 2)}")
    song_lua.append("SongData.Offset = 0")
    song_lua.append("SongData.ApproachTime = 1.5")
    song_lua.append(f'SongData.SoundId = "rbxassetid://{header_info["SoundId"].replace("rbxassetid://", "")}"')
    song_lua.append(f'SongData.Artist = "{header_info["Artist"]}"')
    song_lua.append(f'SongData.License = "{header_info["License"]}"')
    song_lua.append(f'SongData.Source = "{header_info["Source"]}"')
    song_lua.append(f'SongData.Copyright = "{header_info["Copyright"]}"')
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 악기별 난이도 등급 (1 ~ 5)")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.InstrumentRatings = {")
    song_lua.append("\tDrum = 3,")
    song_lua.append("\tGuitar = 3,")
    song_lua.append("\tBass = 1,")
    song_lua.append("\tKeyboard = 1")
    song_lua.append("}")
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 판정 구간")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.Judgement = {")
    song_lua.append("\tPerfect = 0.05,")
    song_lua.append("\tGreat   = 0.10,")
    song_lua.append("\tGood    = 0.18,")
    song_lua.append("\tMiss    = 0.30")
    song_lua.append("}")
    
    # Countdown
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 프리카운트(카운트다운) 정보")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.CountdownNotes = {")
    for idx, c in enumerate(countdown_notes):
        comma = "," if idx < len(countdown_notes) - 1 else ""
        song_lua.append(f"\t{{ time = {c['time']}, note = {c['note']}, number = {c['number']} }}{comma}")
    song_lua.append("}")
    
    # Difficulties
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 난이도 데이터 (악기 파트별)")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.Difficulties = {")
    
    difficulty_sets = [
        ('Difficulty5', d5),
        ('Difficulty4', d4),
        ('Difficulty3', d3),
        ('Normal',      d3)
    ]
    
    for d_idx, (diff_name, by_inst) in enumerate(difficulty_sets):
        diff_comma = ',' if d_idx < len(difficulty_sets) - 1 else ''
        song_lua.append(f"\t{diff_name} = {{")
        
        instruments = ['Drum', 'Bass', 'Guitar', 'Keyboard']
        for i_idx, inst in enumerate(instruments):
            inst_notes = by_inst.get(inst, [])
            inst_comma = "," if i_idx < len(instruments) - 1 else ""
            song_lua.append(f"\t\t{inst} = {{")
            song_lua.append("\t\t\tNotes = {")
            song_lua.extend(format_notes_lua(inst_notes))
            song_lua.append("\t\t\t}")
            song_lua.append(f"\t\t}}{inst_comma}")
            
        song_lua.append(f"\t}}{diff_comma}")
    song_lua.append("}")
    
    # Difficulty labels
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 난이도 레이블")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.DifficultyLabels = {")
    song_lua.append('\t["Difficulty5"] = "Lv.5 ★★★★★",')
    song_lua.append('\t["Difficulty4"] = "Lv.4 ★★★★☆",')
    song_lua.append('\t["Difficulty3"] = "Lv.3 ★★★☆☆",')
    song_lua.append("}")
    
    song_lua.append("")
    song_lua.append('SongData.SelectedDifficulty = "Normal"')
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 노트 생성 함수")
    song_lua.append("-----------------------------------")
    
    get_notes_func = """function SongData:GetActiveNotes(instrument)
	local diff = SongData.Difficulties[SongData.SelectedDifficulty]
				 or SongData.Difficulties["Difficulty5"]
	if not diff then return {} end
	local instData = diff[instrument]
	if not instData then return {} end
	local notes = {}
	for _, note in ipairs(instData.Notes) do
		local noteTime = note.time + SongData.Offset
		table.insert(notes, {
			lane = note.lane,
			beat = note.beat,
			time = noteTime,
			spawnTime = noteTime - SongData.ApproachTime,
			hit = false,
			spawned = false
		})
	end
	return notes
end"""
    song_lua.append(get_notes_func)
    
    # Special Keyboard Clone for PusanDR
    if song_key == 'PusanDR':
        keyboard_clone = """
-- 키보드(Keyboard) 파트가 정의되어 있지 않은 경우, 기타(Guitar) 파트의 노트를 복사하여 메모리 상에 동적 생성합니다.
for _, diffData in pairs(SongData.Difficulties) do
	if diffData.Guitar and not diffData.Keyboard then
		diffData.Keyboard = { Notes = {} }
		for _, note in ipairs(diffData.Guitar.Notes) do
			table.insert(diffData.Keyboard.Notes, {
				time = note.time, beat = note.beat,
				lane = note.lane, note = note.note, velocity = note.velocity
			})
		end
		print("[SongData] Dynamically generated Keyboard difficulty notes by cloning Guitar notes.")
	end
end"""
        song_lua.append(keyboard_clone)
        
    song_lua.append("")
    song_lua.append("return SongData")
    
    # Save
    with open(lua_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(song_lua) + '\n')
        
    print(f"Successfully converted and saved: {lua_path}")

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print("Usage: python scratch/convert_any_song.py [SongKey]")
        print("SongKeys: DontCry, FunUpbeat, PusanDR")
    else:
        convert_song(sys.argv[1])
