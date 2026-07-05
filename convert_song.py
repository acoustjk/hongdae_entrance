import mido
import os

def convert():
    script_dir = os.path.dirname(os.path.abspath(__file__))
    midi_path = os.path.join(script_dir, "Songs", "Don't Cry", "Don't Cry (d3, g3, b1, k1).mid")
    song_lua_path = os.path.join(script_dir, "src", "shared", "Modules", "SongData_DontCry.lua")
    
    if not os.path.exists(midi_path):
        print(f"Error: MIDI file not found at {midi_path}")
        return
        
    mid = mido.MidiFile(midi_path)
    
    # 1. Find BPM
    bpm = 120.0
    for track in mid.tracks:
        for msg in track:
            if msg.type == 'set_tempo':
                bpm = mido.tempo2bpm(msg.tempo)
                break
                
    beat_time = 60.0 / bpm
    print(f"Detected BPM: {bpm} (beat_time: {beat_time:.4f}s)")
    
    # 2. Extract and classify notes
    curr_time = 0.0
    instrument_notes = {
        'Drum': [],
        'Bass': [],
        'Guitar': [],
        'Keyboard': []
    }
    countdown_notes = []
    sync_note_time = None
    
    # Define standard pitch to lane mappings (C, D, E, F -> lanes 1, 2, 3, 4)
    def pitch_to_lane(pitch):
        mod = pitch % 12
        if mod == 0: return 1 # C
        if mod == 2: return 2 # D
        if mod == 4: return 3 # E
        if mod == 5: return 4 # F
        return 1 # Fallback
        
    for msg in mid:
        curr_time += msg.time
        if msg.type == 'note_on' and msg.velocity > 0:
            pitch = msg.note
            t = round(curr_time, 4)
            b = round(t / beat_time, 4)
            v = msg.velocity
            
            # Map based on standard MIDI note numbers (Middle C = C3 / Note 60 in DAW)
            if pitch in [48, 50, 52, 53]: # DAW: C2 ~ F2 -> Drum
                instrument_notes['Drum'].append({
                    'time': t,
                    'beat': b,
                    'lane': pitch_to_lane(pitch),
                    'note': pitch,
                    'velocity': v
                })
            elif pitch in [60, 62, 64, 65]: # DAW: C3 ~ F3 -> Bass
                instrument_notes['Bass'].append({
                    'time': t,
                    'beat': b,
                    'lane': pitch_to_lane(pitch),
                    'note': pitch,
                    'velocity': v
                })
            elif pitch in [72, 74, 76, 77]: # DAW: C4 ~ F4 -> Guitar
                instrument_notes['Guitar'].append({
                    'time': t,
                    'beat': b,
                    'lane': pitch_to_lane(pitch),
                    'note': pitch,
                    'velocity': v
                })
            elif pitch in [84, 86, 88, 89]: # DAW: C5 ~ F5 -> Keyboard
                instrument_notes['Keyboard'].append({
                    'time': t,
                    'beat': b,
                    'lane': pitch_to_lane(pitch),
                    'note': pitch,
                    'velocity': v
                })
            elif pitch in [120, 122, 124, 125, 126]: # DAW: c8, d8, e8, f8 -> Countdown
                num_map = {120: 1, 122: 2, 124: 3, 125: 4, 126: 4}
                countdown_notes.append({
                    'time': t,
                    'note': pitch,
                    'number': num_map[pitch]
                })
            elif pitch == 127: # DAW: g8 -> Sync Note
                sync_note_time = t
                print(f"Found G8 Audio Sync Note at {t}s")
                
    # Display note counts
    print(f"Notes extracted:")
    print(f" -> Drum: {len(instrument_notes['Drum'])} notes")
    print(f" -> Bass: {len(instrument_notes['Bass'])} notes")
    print(f" -> Guitar: {len(instrument_notes['Guitar'])} notes")
    print(f" -> Keyboard: {len(instrument_notes['Keyboard'])} notes")
    print(f" -> Countdown notes: {len(countdown_notes)}")
    
    # 3. Generate SongData_DontCry.lua
    song_lua = []
    song_lua.append("local SongData = {}")
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 기본 설정")
    song_lua.append("-----------------------------------")
    song_lua.append('SongData.Title = "Don\'t Cry"')
    song_lua.append(f"SongData.BPM = {bpm}")
    song_lua.append("SongData.Offset = 0")
    song_lua.append("SongData.ApproachTime = 1.5")
    song_lua.append('-- TODO: 로블록스에 오디오 업로드 후 본인의 오디오 에셋 ID(rbxassetid://...)로 수정해 주세요.')
    song_lua.append('SongData.SoundId = "rbxassetid://128628290429774"')
    song_lua.append('SongData.Artist = "Pipe Choir"')
    song_lua.append('SongData.License = "CC BY"')
    song_lua.append('SongData.Source = "Free Music Archive"')
    song_lua.append('SongData.Copyright = "Don\'t Cry by Pipe Choir is licensed under a Creative Commons Attribution License (CC BY). Source: Free Music Archive."')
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
    
    # Write countdown notes list
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 프리카운트(카운트다운) 정보")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.CountdownNotes = {")
    for idx, c in enumerate(countdown_notes):
        comma = "," if idx < len(countdown_notes) - 1 else ""
        song_lua.append(f"\t{{ time = {c['time']}, note = {c['note']}, number = {c['number']} }}{comma}")
    song_lua.append("}")
    
    # Write difficulty notes
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 난이도 데이터 (악기 파트별)")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.Difficulties = {")
    song_lua.append("\tNormal = {")
    
    instruments = ['Drum', 'Bass', 'Guitar', 'Keyboard']
    for i_idx, inst in enumerate(instruments):
        inst_notes = instrument_notes[inst]
        song_lua.append(f"\t\t{inst} = {{")
        song_lua.append("\t\t\tNotes = {")
        for idx, n in enumerate(inst_notes):
            comma = "," if idx < len(inst_notes) - 1 else ""
            song_lua.append("\t\t\t\t{")
            song_lua.append(f"\t\t\t\t\ttime = {n['time']},")
            song_lua.append(f"\t\t\t\t\tbeat = {n['beat']},")
            song_lua.append(f"\t\t\t\t\tlane = {n['lane']},")
            song_lua.append(f"\t\t\t\t\tnote = {n['note']},")
            song_lua.append(f"\t\t\t\t\tvelocity = {n['velocity']}")
            song_lua.append("\t\t\t\t}" + comma)
        song_lua.append("\t\t\t}")
        comma_inst = "," if i_idx < len(instruments) - 1 else ""
        song_lua.append("\t\t}" + comma_inst)
        
    song_lua.append("\t}")
    song_lua.append("}")
    song_lua.append("")
    song_lua.append('SongData.SelectedDifficulty = "Normal"')
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 노트 생성 함수")
    song_lua.append("-----------------------------------")
    song_lua.append("function SongData:GetActiveNotes(instrument)")
    song_lua.append("\tlocal diff = SongData.Difficulties[SongData.SelectedDifficulty]")
    song_lua.append("\tif not diff then return {} end")
    song_lua.append("\tlocal instData = diff[instrument]")
    song_lua.append("\tif not instData then return {} end")
    song_lua.append("\tlocal notes = {}")
    song_lua.append("\tfor _, note in ipairs(instData.Notes) do")
    song_lua.append("\t\tlocal noteTime = note.time + SongData.Offset")
    song_lua.append("\t\ttable.insert(notes, {")
    song_lua.append("\t\t\tlane = note.lane,")
    song_lua.append("\t\t\tbeat = note.beat,")
    song_lua.append("\t\t\ttime = noteTime,")
    song_lua.append("\t\t\tspawnTime = noteTime - SongData.ApproachTime,")
    song_lua.append("\t\t\thit = false,")
    song_lua.append("\t\t\tspawned = false")
    song_lua.append("\t\t})")
    song_lua.append("\tend")
    song_lua.append("\treturn notes")
    song_lua.append("end")
    song_lua.append("")
    song_lua.append("return SongData")
    
    # Write file
    os.makedirs(os.path.dirname(song_lua_path), exist_ok=True)
    with open(song_lua_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(song_lua) + '\n')
        
    print(f"Success: Generated Roblox module script at {song_lua_path}")

if __name__ == '__main__':
    convert()
