import mido
import os

def inspect():
    script_dir = r"c:\develop\RobloxRhythm"
    midi_path = os.path.join(script_dir, "Songs", "Don't Cry", "Don't Cry (d3, g3, b1, k1).mid")
    
    if not os.path.exists(midi_path):
        print(f"Error: File not found {midi_path}")
        return
        
    mid = mido.MidiFile(midi_path)
    print(f"MIDI file ticks_per_beat: {mid.ticks_per_beat}")
    
    # Let's inspect track by track
    for i, track in enumerate(mid.tracks):
        print(f"\nTrack {i}: {track.name if hasattr(track, 'name') else 'Unnamed'}")
        abs_tick = 0
        for msg in track:
            if hasattr(msg, 'time'):
                abs_tick += msg.time
            if msg.type == 'note_on' and msg.velocity > 0:
                pitch = msg.note
                if pitch >= 120:
                    print(f"  Note On: tick={abs_tick}, note={pitch}, velocity={msg.velocity}")

if __name__ == '__main__':
    inspect()
