import os

def check_file(path, required_terms):
    print(f"Checking {path}...")
    if not os.path.exists(path):
        print(f"  [ERROR] File does not exist!")
        return False
    
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    all_ok = True
    for term in required_terms:
        if term not in content:
            print(f"  [MISSING] '{term}'")
            all_ok = False
        else:
            print(f"  [OK] '{term}'")
            
    # Check matching braces
    braces_open = content.count('{')
    braces_close = content.count('}')
    if braces_open != braces_close:
        print(f"  [WARNING] Unmatched curly braces! {{ is {braces_open}, }} is {braces_close}")
        all_ok = False
    else:
        print(f"  [OK] Matching curly braces count ({braces_open})")
        
    return all_ok

def main():
    songs_ok = check_file("src/shared/Modules/SongData_FunUpbeat.lua", [
        'SongData.Title = "Fun Upbeat Energetic Pop Rock"',
        'SongData.BPM = 175.0',
        'SongData.SoundId = "rbxassetid://123431421494839"',
        'SongData.CountdownNotes = {',
        'SongData.Difficulties = {',
        'Difficulty5 = {',
        'Difficulty4 = {',
        'Difficulty3 = {',
        'Normal = {',
        'SongData.DifficultyLabels = {',
        'function SongData:GetActiveNotes(instrument)',
        'return SongData'
    ])
    
    song_mgr_ok = check_file("src/shared/Modules/SongData.lua", [
        'FunUpbeat = "SongData_FunUpbeat"'
    ])
    
    server_ok = check_file("src/server/GameManager.server.lua", [
        'local playable = {"DontCry", "FunUpbeat"}',
        'nextSong == "FunUpbeat"'
    ])
    
    client_ok = check_file("src/client/StarterCharacterScripts/Notetest.client.lua", [
        '{"DontCry", "FunUpbeat", "Random"}',
        'myChosenSong == "FunUpbeat"',
        'FunUpbeat = {',
        'name = "Fun Upbeat Energetic Pop Rock"'
    ])
    
    if songs_ok and song_mgr_ok and server_ok and client_ok:
        print("\n[SUCCESS] All verification checks passed!")
    else:
        print("\n[FAILURE] Verification checks failed!")

if __name__ == '__main__':
    main()
