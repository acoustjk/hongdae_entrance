"""
fix_songdata.py

깨진 SongData_*.lua 파일을 복구합니다.
- 기존 Difficulties 블록에서 Difficulty5 (원본) 노트를 파싱
- Difficulty4, Difficulty3 버전을 새로 생성
- 올바른 footer(GetActiveNotes 함수) 작성
- 완전히 새로운 Lua 파일로 저장
"""

import re
import random
import os
import copy

random.seed(42)

# ──────────────────────────────────────────────────────────────
# 노트 블록 정규식
# ──────────────────────────────────────────────────────────────

NOTE_BLOCK_RE = re.compile(
    r'\{\s*\r?\n'
    r'\s*time\s*=\s*([0-9.]+),\s*\r?\n'
    r'\s*beat\s*=\s*([0-9.]+),\s*\r?\n'
    r'\s*lane\s*=\s*([0-9]+),\s*\r?\n'
    r'\s*note\s*=\s*([0-9]+),\s*\r?\n'
    r'\s*velocity\s*=\s*([0-9]+)\s*\r?\n'
    r'\s*\}',
    re.MULTILINE
)

TIME_TOLERANCE = 0.001


def find_difficulty5_notes(lua_text):
    """
    SongData.Difficulties = { Difficulty5 = { Drum = { Notes = {...} } } ... }
    에서 Difficulty5 섹션의 악기별 노트를 파싱한다.
    """
    instruments = ['Drum', 'Bass', 'Guitar', 'Keyboard']
    result = {}

    # Difficulties 블록 전체를 먼저 추출
    diff_start = lua_text.find('SongData.Difficulties = {')
    if diff_start == -1:
        # 혹시 Normal 섹션만 있는 구버전
        diff_start = lua_text.find('SongData.Difficulties = {\r\n\tNormal')
        if diff_start == -1:
            raise ValueError("SongData.Difficulties not found")

    # 중괄호 깊이로 블록 끝 찾기
    depth = 0
    diff_end = -1
    for i in range(diff_start, len(lua_text)):
        if lua_text[i] == '{':
            depth += 1
        elif lua_text[i] == '}':
            depth -= 1
            if depth == 0:
                diff_end = i + 1
                break

    if diff_end == -1:
        raise ValueError("Could not find end of Difficulties block")

    difficulties_block = lua_text[diff_start:diff_end]

    # Difficulty5 섹션 찾기 (없으면 Normal 섹션 사용)
    section_key = 'Difficulty5'
    if section_key not in difficulties_block:
        section_key = 'Normal'
    if section_key not in difficulties_block:
        raise ValueError(f"Neither Difficulty5 nor Normal found in Difficulties block")

    print(f"  Reading notes from section: {section_key}")

    # section 블록 추출
    pattern = re.compile(rf'\b{section_key}\s*=\s*\{{', re.MULTILINE)
    m = pattern.search(difficulties_block)
    if not m:
        raise ValueError(f"{section_key} section pattern not matched")

    sec_start = m.end()
    depth = 1
    pos = sec_start
    while pos < len(difficulties_block) and depth > 0:
        c = difficulties_block[pos]
        if c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
        pos += 1
    section_text = difficulties_block[sec_start:pos-1]

    # 각 악기별 Notes 추출
    for inst in instruments:
        inst_pattern = re.compile(rf'\b{inst}\s*=\s*\{{\s*\r?\n\s*Notes\s*=\s*\{{', re.MULTILINE)
        im = inst_pattern.search(section_text)
        if not im:
            result[inst] = []
            continue

        inst_start = im.end()
        depth = 1
        pos2 = inst_start
        while pos2 < len(section_text) and depth > 0:
            c = section_text[pos2]
            if c == '{':
                depth += 1
            elif c == '}':
                depth -= 1
            pos2 += 1
        notes_text = section_text[inst_start:pos2-1]

        notes = []
        for nm in NOTE_BLOCK_RE.finditer(notes_text):
            notes.append({
                'time':     float(nm.group(1)),
                'beat':     float(nm.group(2)),
                'lane':     int(nm.group(3)),
                'note':     int(nm.group(4)),
                'velocity': int(nm.group(5)),
            })
        result[inst] = notes
        print(f"    [{inst}] {len(notes)} notes from {section_key}")

    return result


def group_by_time(notes):
    if not notes:
        return []
    sorted_notes = sorted(notes, key=lambda n: n['time'])
    groups = []
    current_time = sorted_notes[0]['time']
    current_group = []
    for note in sorted_notes:
        if abs(note['time'] - current_time) <= TIME_TOLERANCE:
            current_group.append(note)
        else:
            groups.append((current_time, current_group))
            current_time = note['time']
            current_group = [note]
    if current_group:
        groups.append((current_time, current_group))
    return groups


def apply_difficulty_4(notes):
    """동시 3개 이상 → 2개로 감소"""
    groups = group_by_time(notes)
    result = []
    for (t, group) in groups:
        if len(group) >= 3:
            group = random.sample(group, 2)
        result.extend(group)
    result.sort(key=lambda n: n['time'])
    return result


def apply_difficulty_3(notes):
    """동시 2개 이상 → 1개만 남김"""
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


def build_difficulties_lua(d5, d4, d3):
    """Difficulties 블록 전체를 문자열로 생성"""
    instruments = ['Drum', 'Bass', 'Guitar', 'Keyboard']
    sets = [
        ('Difficulty5', d5),
        ('Difficulty4', d4),
        ('Difficulty3', d3),
        ('Normal',      d3),  # 기존 코드 호환 (Normal = Lv3)
    ]

    lines = ['SongData.Difficulties = {']
    for d_idx, (dname, by_inst) in enumerate(sets):
        diff_comma = ',' if d_idx < len(sets) - 1 else ''
        lines.append(f'\t{dname} = {{')
        for i_idx, inst in enumerate(instruments):
            inst_notes = by_inst.get(inst, [])
            inst_comma = ',' if i_idx < len(instruments) - 1 else ''
            lines.append(f'\t\t{inst} = {{')
            lines.append('\t\t\tNotes = {')
            lines.extend(format_notes_lua(inst_notes))
            lines.append('\t\t\t}')
            lines.append(f'\t\t}}{inst_comma}')
        lines.append(f'\t}}{diff_comma}')
    lines.append('}')
    return '\n'.join(lines)


def extract_header(lua_text):
    """
    SongData.Difficulties = { ... } 블록 이전의 모든 내용을 반환.
    (기본 설정, InstrumentRatings, Judgement, CountdownNotes 포함)
    """
    diff_start = lua_text.find('SongData.Difficulties = {')
    if diff_start == -1:
        raise ValueError("SongData.Difficulties not found")
    return lua_text[:diff_start].rstrip()


def build_footer_pusan():
    return """

SongData.SelectedDifficulty = "Difficulty5"

-----------------------------------
-- 난이도 레이블
-----------------------------------
SongData.DifficultyLabels = {
\t["Difficulty5"] = "Lv.5 ★★★★★",
\t["Difficulty4"] = "Lv.4 ★★★★☆",
\t["Difficulty3"] = "Lv.3 ★★★☆☆",
}

-----------------------------------
-- 노트 생성 함수
-----------------------------------
function SongData:GetActiveNotes(instrument)
\tlocal diff = SongData.Difficulties[SongData.SelectedDifficulty]
\t\t\t or SongData.Difficulties["Difficulty5"]
\tif not diff then return {} end
\tlocal instData = diff[instrument]
\tif not instData then return {} end
\tlocal notes = {}
\tfor _, note in ipairs(instData.Notes) do
\t\tlocal noteTime = note.time + SongData.Offset
\t\ttable.insert(notes, {
\t\t\tlane = note.lane,
\t\t\tbeat = note.beat,
\t\t\ttime = noteTime,
\t\t\tspawnTime = noteTime - SongData.ApproachTime,
\t\t\thit = false,
\t\t\tspawned = false
\t\t})
\tend
\treturn notes
end

-- 키보드(Keyboard) 파트가 없으면 기타(Guitar) 파트를 복사합니다.
for _, diffData in pairs(SongData.Difficulties) do
\tif diffData.Guitar and not diffData.Keyboard then
\t\tdiffData.Keyboard = { Notes = {} }
\t\tfor _, note in ipairs(diffData.Guitar.Notes) do
\t\t\ttable.insert(diffData.Keyboard.Notes, {
\t\t\t\ttime = note.time, beat = note.beat,
\t\t\t\tlane = note.lane, note = note.note, velocity = note.velocity
\t\t\t})
\t\tend
\t\tprint("[SongData] Dynamically generated Keyboard notes by cloning Guitar notes.")
\tend
end

return SongData
"""


def build_footer_generic():
    return """

SongData.SelectedDifficulty = "Difficulty5"

-----------------------------------
-- 난이도 레이블
-----------------------------------
SongData.DifficultyLabels = {
\t["Difficulty5"] = "Lv.5 ★★★★★",
\t["Difficulty4"] = "Lv.4 ★★★★☆",
\t["Difficulty3"] = "Lv.3 ★★★☆☆",
}

-----------------------------------
-- 노트 생성 함수
-----------------------------------
function SongData:GetActiveNotes(instrument)
\tlocal diff = SongData.Difficulties[SongData.SelectedDifficulty]
\t\t\t or SongData.Difficulties["Difficulty5"]
\tif not diff then return {} end
\tlocal instData = diff[instrument]
\tif not instData then return {} end
\tlocal notes = {}
\tfor _, note in ipairs(instData.Notes) do
\t\tlocal noteTime = note.time + SongData.Offset
\t\ttable.insert(notes, {
\t\t\tlane = note.lane,
\t\t\tbeat = note.beat,
\t\t\ttime = noteTime,
\t\t\tspawnTime = noteTime - SongData.ApproachTime,
\t\t\thit = false,
\t\t\tspawned = false
\t\t})
\tend
\treturn notes
end

return SongData
"""


def process_song_file(src_path, dst_path, song_key):
    print(f"\n{'='*60}")
    print(f" Processing: {os.path.basename(src_path)}")
    print(f"{'='*60}")

    with open(src_path, 'r', encoding='utf-8') as f:
        lua_text = f.read()

    # 1. 원본(Difficulty5) 노트 파싱
    d5 = find_difficulty5_notes(lua_text)

    # 2. 난이도 적용
    d4 = {}
    d3 = {}
    for inst, notes in d5.items():
        d4[inst] = apply_difficulty_4(copy.deepcopy(notes))
        d3[inst] = apply_difficulty_3(copy.deepcopy(notes))
        print(f"  [{inst}] Lv5={len(notes)} Lv4={len(d4[inst])} Lv3={len(d3[inst])}")

    # 3. 헤더 추출
    header = extract_header(lua_text)

    # 4. Difficulties 블록 생성
    diff_block = build_difficulties_lua(d5, d4, d3)

    # 5. Footer 생성
    if song_key == 'PusanDR':
        footer = build_footer_pusan()
    else:
        footer = build_footer_generic()

    # 6. 최종 파일 조립
    new_content = header + '\n' + diff_block + footer

    # 7. 저장
    with open(dst_path, 'w', encoding='utf-8') as f:
        f.write(new_content)

    print(f"  -> Saved: {dst_path}")
    print(f"  -> Total lines: {new_content.count(chr(10))}")


def main():
    script_dir = os.path.dirname(os.path.abspath(__file__))
    modules_dir = os.path.join(script_dir, 'src', 'shared', 'Modules')

    songs = [
        {'key': 'PusanDR',  'path': os.path.join(modules_dir, 'SongData_PusanDR.lua')},
        {'key': 'DontCry',  'path': os.path.join(modules_dir, 'SongData_DontCry.lua')},
    ]

    for song in songs:
        process_song_file(song['path'], song['path'], song['key'])

    print("\n모든 곡 처리 완료!")


if __name__ == '__main__':
    main()
