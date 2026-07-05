import mido
import os

def convert():
    script_dir = os.path.dirname(os.path.abspath(__file__))
    midi_path = os.path.join(script_dir, 'pusan_dr.mid')
    song_data_path = os.path.join(script_dir, 'src/shared/Modules/SongData.lua')
    note_data_path = os.path.join(script_dir, 'src/shared/Modules/NoteData.lua')

    mid = mido.MidiFile(midi_path)
    
    # 1. Extract notes and find BPM
    bpm = 100.0
    for track in mid.tracks:
        for msg in track:
            if msg.type == 'set_tempo':
                bpm = mido.tempo2bpm(msg.tempo)
                break
                
    curr_time = 0.0
    instrument_notes = {
        'Drum': [],
        'Guitar': [],
        'Bass': []
    }
    
    drum_count = 0
    guitar_count = 0
    bass_count = 0
    
    beat_time = 60.0 / bpm
    total_notes_count = 0
    
    for msg in mid:
        curr_time += msg.time
        if msg.type == 'note_on' and msg.velocity > 0:
            pitch = msg.note
            t = round(curr_time, 4)
            b = round(t / beat_time, 4)
            v = msg.velocity
            total_notes_count += 1
            
            # Classify instrument based on pitch range
            if pitch >= 60:
                drum_count += 1
                lane = (drum_count - 1) % 4 + 1
                instrument_notes['Drum'].append({
                    'time': t,
                    'beat': b,
                    'lane': lane,
                    'pitch': pitch,
                    'velocity': v
                })
            elif pitch >= 55: # 55 ~ 59
                guitar_count += 1
                lane = (guitar_count - 1) % 4 + 1
                instrument_notes['Guitar'].append({
                    'time': t,
                    'beat': b,
                    'lane': lane,
                    'pitch': pitch,
                    'velocity': v
                })
            else: # <= 54 (typically 52, 53)
                bass_count += 1
                lane = (bass_count - 1) % 4 + 1
                instrument_notes['Bass'].append({
                    'time': t,
                    'beat': b,
                    'lane': lane,
                    'pitch': pitch,
                    'velocity': v
                })

    print(f"Total Notes: {total_notes_count}")
    print(f" -> Drum: {drum_count} notes")
    print(f" -> Guitar: {guitar_count} notes")
    print(f" -> Bass: {bass_count} notes")

    # 3. Generate SongData.lua
    song_lua = []
    song_lua.append("local SongData = {}")
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 기본 설정")
    song_lua.append("-----------------------------------")
    song_lua.append('SongData.Title = "Pusan DR"')
    song_lua.append(f"SongData.BPM = {bpm}")
    song_lua.append("SongData.Offset = 0")
    song_lua.append("SongData.ApproachTime = 1.5")
    song_lua.append('SongData.SoundId = "rbxassetid://87414642647868"')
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
    song_lua.append("")
    song_lua.append("-----------------------------------")
    song_lua.append("-- 난이도 데이터 (악기 파트별)")
    song_lua.append("-----------------------------------")
    song_lua.append("SongData.Difficulties = {")
    song_lua.append("\tNormal = {")
    
    instruments = ['Drum', 'Guitar', 'Bass']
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
            song_lua.append(f"\t\t\t\t\tnote = {n['pitch']},")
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
    
    with open(song_data_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(song_lua) + '\n')
        
    print(f"Generated {song_data_path}.")

    # 4. Generate NoteData.lua
    note_lua = []
    note_lua.append("return {")
    for inst, notes_list in instrument_notes.items():
        note_lua.append(f"\t-- {inst} notes")
        for idx, n in enumerate(notes_list):
            note_lua.append(f"\t{{ instrument = '{inst}', time = {n['time']}, lane = {n['lane']}, note = {n['pitch']} }},")
    note_lua.append("}")
    
    with open(note_data_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(note_lua) + '\n')
        
    print(f"Generated {note_data_path}.")

if __name__ == '__main__':
    convert()
