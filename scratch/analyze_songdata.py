import re

def analyze_file(filepath):
    print(f"=== Analyzing {filepath} ===")
    with open(filepath, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    
    print("Line 1:", repr(lines[0]))
    print("Total lines:", len(lines))
    
    # Check for return statement
    returns = []
    for i, line in enumerate(lines):
        if "return" in line:
            returns.append((i+1, line.strip()))
    print("Return statements found:")
    for num, line in returns:
        print(f"  Line {num}: {line}")

analyze_file("src/shared/Modules/SongData.lua")
analyze_file("src/shared/Modules/SongData_PusanDR.lua")
analyze_file("src/shared/Modules/SongData_Random.lua")
