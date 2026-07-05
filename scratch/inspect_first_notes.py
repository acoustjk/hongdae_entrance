import mido
import os

def inspect():
    script_dir = r"c:\develop\RobloxRhythm"
    midi_path = os.path.join(script_dir, "Songs", "Don't Cry", "Don't Cry (d3, g3, b1, k1).mid")
    
    if not os.path.exists(midi_path):
        print(f"Error: File not found {midi_path}")
        return
        
    mid = mido.MidiFile(midi_path)
    
    bpm = 120.0
    for track in mid.tracks:
        for msg in track:
            if msg.type == 'set_tempo':
                bpm = mido.tempo2bpm(msg.tempo)
                break
    beat_time = 60.0 / bpm
    
    # Classify notes
    instrument_first_notes = {
        'Drum': [],
        'Bass': [],
        'Guitar': [],
        'Keyboard': []
    }
    
    curr_time = 0.0
    for msg in mid:
        curr_time += msg.time
        if msg.type == 'note_on' and msg.velocity > 0:
            pitch = msg.note
            t = round(curr_time, 4)
            if pitch in [48, 50, 52, 53]:
                instrument_first_notes['Drum'].append(t)
            elif pitch in [60, 62, 64, 65]:
                instrument_first_notes['Bass'].append(t)
            elif pitch in [72, 74, 76, 77]:
                instrument_first_notes['Guitar'].append(t)
            elif pitch in [84, 86, 88, 89]:
                instrument_first_notes['Keyboard'].append(t)

    for inst, times in instrument_first_notes.items():
        print(f"\n{inst} first 10 notes:")
        for t in times[:10]:
            print(f"  {t}s")

if __name__ == '__main__':
    inspect()
