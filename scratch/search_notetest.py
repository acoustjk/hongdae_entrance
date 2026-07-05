import re

with open("src/client/StarterCharacterScripts/Notetest.client.lua", "r", encoding="utf-8") as f:
    content = f.read()

lines = content.splitlines()

def find_pattern(pattern):
    print(f"=== Matches for {pattern} ===")
    p = re.compile(pattern, re.IGNORECASE)
    for idx, line in enumerate(lines):
        if p.search(line):
            print(f"Line {idx+1}: {line.strip()}")

find_pattern("ReadyBtn")
find_pattern("LeaveBtn")
find_pattern("CancelBtn")
