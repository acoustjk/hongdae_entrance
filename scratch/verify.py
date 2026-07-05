files = {
    'src/shared/Modules/SongData_PusanDR.lua': ['Difficulty5', 'Difficulty4', 'Difficulty3', 'DifficultyLabels', 'GetActiveNotes', 'return SongData'],
    'src/shared/Modules/SongData_DontCry.lua': ['Difficulty5', 'Difficulty4', 'Difficulty3', 'DifficultyLabels', 'GetActiveNotes', 'return SongData'],
    'src/server/GameManager.server.lua': ['SelectDifficulty', 'SelectedDifficulty', 'SelectDifficulty.OnServerEvent'],
    'src/client/StarterCharacterScripts/Notetest.client.lua': ['SelectDifficulty', 'DiffRow', 'DiffLabel', 'DiffPrevBtn', 'DiffNextBtn', 'changeDifficulty'],
    'default.project.json': ['SelectDifficulty'],
}
for path, checks in files.items():
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    print(f'== {path} ==')
    for c in checks:
        found = c in content
        status = 'OK' if found else 'MISSING'
        print(f'  [{status}] {c}')
