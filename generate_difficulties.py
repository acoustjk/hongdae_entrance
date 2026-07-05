"""
generate_difficulties.py

기존 SongData_*.lua 파일을 읽어서 난이도 4, 3 버전을 만든다.

난이도 규칙:
  - 5 (원본): 원본 그대로
  - 4: 동시에 연주해야 하는 노트(같은 time)가 3개 이상이면 랜덤으로 삭제해
       동시 노트가 최대 2개가 되도록 만들기
  - 3: 동시에 연주해야 하는 노트가 2개 이상이면 랜덤으로 삭제해
       동시 노트가 하나도 없도록 만들기 (동시 노트 전부 제거 -> 한 개만 남기기)

처리 단위: 악기(Drum, Bass, Guitar, Keyboard) 별 Notes 리스트
같은 악기 내에서 time 이 동일한 노트 그룹을 찾아 위 규칙 적용.
"""

import re
import random
import os
import copy
from collections import defaultdict

random.seed(42)   # 재현 가능한 결과

# ──────────────────────────────────────────────────────────────
# 1) Lua 파일 파서
# ──────────────────────────────────────────────────────────────

NOTE_BLOCK_RE = re.compile(
    r'\{\s*\n'
    r'\s*time\s*=\s*([0-9.]+),\s*\n'
    r'\s*beat\s*=\s*([0-9.]+),\s*\n'
    r'\s*lane\s*=\s*([0-9]+),\s*\n'
    r'\s*note\s*=\s*([0-9]+),\s*\n'
    r'\s*velocity\s*=\s*([0-9]+)\s*\n'
    r'\s*\}',
    re.MULTILINE
)

def parse_notes_from_text(text):
    """Lua 파일 전체 텍스트에서 노트 블록을 전부 파싱해 dict 리스트 반환"""
    notes = []
    for m in NOTE_BLOCK_RE.finditer(text):
        notes.append({
            'time':     float(m.group(1)),
            'beat':     float(m.group(2)),
            'lane':     int(m.group(3)),
            'note':     int(m.group(4)),
            'velocity': int(m.group(5)),
        })
    return notes


def find_instrument_note_blocks(lua_text):
    """
    Difficulties.Normal.{Instrument}.Notes = { … } 구조에서
    각 악기별 노트 목록을 반환한다.
    반환값: dict[instrument_name -> list[note_dict]]
    """
    instruments = ['Drum', 'Bass', 'Guitar', 'Keyboard']
    result = {}

    for inst in instruments:
        # 해당 악기 섹션의 시작 위치 찾기
        pattern = re.compile(
            rf'\b{inst}\s*=\s*\{{\s*\n\s*Notes\s*=\s*\{{',
            re.MULTILINE
        )
        m = pattern.search(lua_text)
        if not m:
            continue

        # Notes = { 뒤 중괄호 깊이 추적으로 닫히는 위치 찾기
        start = m.end()  # Notes = { 의 { 다음
        depth = 1
        pos = start
        while pos < len(lua_text) and depth > 0:
            ch = lua_text[pos]
            if ch == '{':
                depth += 1
            elif ch == '}':
                depth -= 1
            pos += 1

        notes_block = lua_text[start:pos-1]
        notes = []
        for nm in NOTE_BLOCK_RE.finditer(notes_block):
            notes.append({
                'time':     float(nm.group(1)),
                'beat':     float(nm.group(2)),
                'lane':     int(nm.group(3)),
                'note':     int(nm.group(4)),
                'velocity': int(nm.group(5)),
            })
        result[inst] = notes

    return result


# ──────────────────────────────────────────────────────────────
# 2) 난이도 적용 함수
# ──────────────────────────────────────────────────────────────

TIME_TOLERANCE = 0.001   # 같은 타임 판정 허용 오차 (초)

def group_by_time(notes):
    """notes 를 time 기준으로 그룹핑. 반환: list[(time, [note, ...])]"""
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
    """
    난이도 4: 동시 노트 3개 이상 -> 2개가 될 때까지 랜덤 삭제
    """
    groups = group_by_time(notes)
    result = []
    for (t, group) in groups:
        if len(group) >= 3:
            group = random.sample(group, 2)
        result.extend(group)
    result.sort(key=lambda n: n['time'])
    return result


def apply_difficulty_3(notes):
    """
    난이도 3: 동시 노트 2개 이상 -> 1개만 남기고 나머지 삭제
    """
    groups = group_by_time(notes)
    result = []
    for (t, group) in groups:
        if len(group) >= 2:
            group = [random.choice(group)]
        result.extend(group)
    result.sort(key=lambda n: n['time'])
    return result


# ──────────────────────────────────────────────────────────────
# 3) Lua 출력 생성
# ──────────────────────────────────────────────────────────────

def format_notes_lua(notes, indent='\t\t\t\t'):
    """note dict 리스트 -> Lua 테이블 문자열"""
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


def build_difficulties_block(original_by_instrument, d4_by_instrument, d3_by_instrument):
    """
    Difficulties = {
        Difficulty5 = { ... 원본 ... },
        Difficulty4 = { ... d4 ... },
        Difficulty3 = { ... d3 ... },
        Normal       = { ... d3 ... }   -- GetActiveNotes 기본 참조용 (가장 쉬운)
    }
    블록 문자열 반환
    """
    instruments = ['Drum', 'Bass', 'Guitar', 'Keyboard']
    difficulty_sets = [
        ('Difficulty5', original_by_instrument),
        ('Difficulty4', d4_by_instrument),
        ('Difficulty3', d3_by_instrument),
        ('Normal',      d3_by_instrument),   # Normal 키워드는 기존 코드와 호환
    ]

    lines = []
    lines.append('SongData.Difficulties = {')

    for d_idx, (diff_name, by_inst) in enumerate(difficulty_sets):
        diff_comma = ',' if d_idx < len(difficulty_sets) - 1 else ''
        lines.append(f'\t{diff_name} = {{')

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
    return lines


def replace_difficulties_block(lua_text, new_block_lines):
    """
    기존 lua_text 의 SongData.Difficulties = { ... } 를
    new_block_lines 로 치환한다.
    """
    start_marker = 'SongData.Difficulties = {'
    start_idx = lua_text.find(start_marker)
    if start_idx == -1:
        raise ValueError("SongData.Difficulties = { not found in lua text")

    # 중괄호 깊이 추적으로 Difficulties 블록 끝 찾기
    depth = 0
    pos = start_idx
    found_end = -1
    for i in range(start_idx, len(lua_text)):
        if lua_text[i] == '{':
            depth += 1
        elif lua_text[i] == '}':
            depth -= 1
            if depth == 0:
                found_end = i
                break

    if found_end == -1:
        raise ValueError("Could not find closing } for SongData.Difficulties")

    before = lua_text[:start_idx]
    after  = lua_text[found_end + 1:]

    return before + '\n'.join(new_block_lines) + after


# ──────────────────────────────────────────────────────────────
# 4) GetActiveNotes 함수를 새 난이도 지원으로 교체
# ──────────────────────────────────────────────────────────────

NEW_GET_ACTIVE_NOTES = '''
SongData.SelectedDifficulty = "Difficulty5"

-----------------------------------
-- 난이도 선택 헬퍼
-----------------------------------
-- Difficulty5=원본(가장 어려움), Difficulty4=동시 max2, Difficulty3=동시 없음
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
\t\t\t\t     or SongData.Difficulties["Difficulty5"]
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
'''


def replace_footer(lua_text, song_id_for_keyboard_clone=None):
    """
    SongData.SelectedDifficulty = ... 이후 ~ return SongData 를 새 footer 로 교체
    """
    # SelectedDifficulty 라인 찾기
    marker = 'SongData.SelectedDifficulty'
    idx = lua_text.rfind(marker)   # 마지막 등장 위치
    if idx == -1:
        # 없으면 return SongData 바로 앞에 삽입
        ret_idx = lua_text.rfind('return SongData')
        new_text = lua_text[:ret_idx].rstrip() + NEW_GET_ACTIVE_NOTES + '\nreturn SongData\n'
        return new_text

    # SelectedDifficulty 이후 전부 새 footer 로 교체
    before = lua_text[:idx].rstrip()

    keyboard_clone_block = ''
    if song_id_for_keyboard_clone == 'PusanDR':
        keyboard_clone_block = '''
-- 키보드(Keyboard) 파트가 정의되어 있지 않은 경우, 기타(Guitar) 파트의 노트를 복사하여 메모리 상에 동적 생성합니다.
for _, diffData in pairs(SongData.Difficulties) do
\tif diffData.Guitar and not diffData.Keyboard then
\t\tdiffData.Keyboard = { Notes = {} }
\t\tfor _, note in ipairs(diffData.Guitar.Notes) do
\t\t\ttable.insert(diffData.Keyboard.Notes, {
\t\t\t\ttime = note.time, beat = note.beat,
\t\t\t\tlane = note.lane, note = note.note, velocity = note.velocity
\t\t\t})
\t\tend
\t\tprint("[SongData] Dynamically generated Keyboard difficulty notes by cloning Guitar notes.")
\tend
end
'''

    return before + NEW_GET_ACTIVE_NOTES + keyboard_clone_block + '\nreturn SongData\n'


# ──────────────────────────────────────────────────────────────
# 5) 메인 처리
# ──────────────────────────────────────────────────────────────

def process_song_file(src_path, dst_path, song_key):
    print(f"\n{'='*60}")
    print(f" Processing: {os.path.basename(src_path)}")
    print(f"{'='*60}")

    with open(src_path, 'r', encoding='utf-8') as f:
        lua_text = f.read()

    # 악기별 노트 파싱
    by_instrument = find_instrument_note_blocks(lua_text)

    stats = {}
    for inst, notes in by_instrument.items():
        stats[inst] = {'orig': len(notes)}
        print(f"  [{inst}] original notes: {len(notes)}")

    # 난이도 적용
    d4 = {}
    d3 = {}
    for inst, notes in by_instrument.items():
        d4[inst] = apply_difficulty_4(copy.deepcopy(notes))
        d3[inst] = apply_difficulty_3(copy.deepcopy(notes))

        removed4 = len(notes) - len(d4[inst])
        removed3 = len(notes) - len(d3[inst])
        print(f"  [{inst}] Lv4 notes: {len(d4[inst])} (removed {removed4}) | "
              f"Lv3 notes: {len(d3[inst])} (removed {removed3})")

    # Difficulties 블록 교체
    new_block = build_difficulties_block(by_instrument, d4, d3)
    new_lua = replace_difficulties_block(lua_text, new_block)

    # Footer 교체
    kbd_clone = song_key if song_key == 'PusanDR' else None
    new_lua = replace_footer(new_lua, kbd_clone)

    # 저장
    os.makedirs(os.path.dirname(dst_path), exist_ok=True)
    with open(dst_path, 'w', encoding='utf-8') as f:
        f.write(new_lua)

    print(f"  -> Saved: {dst_path}")


def main():
    script_dir = os.path.dirname(os.path.abspath(__file__))
    modules_dir = os.path.join(script_dir, 'src', 'shared', 'Modules')

    songs = [
        {
            'key':  'PusanDR',
            'src':  os.path.join(modules_dir, 'SongData_PusanDR.lua'),
            'dst':  os.path.join(modules_dir, 'SongData_PusanDR.lua'),
        },
        {
            'key':  'DontCry',
            'src':  os.path.join(modules_dir, 'SongData_DontCry.lua'),
            'dst':  os.path.join(modules_dir, 'SongData_DontCry.lua'),
        },
    ]

    for song in songs:
        process_song_file(song['src'], song['dst'], song['key'])

    print("\n모든 곡 처리 완료!")
    print("각 SongData 파일에 Difficulty5 / Difficulty4 / Difficulty3 섹션이 추가되었습니다.")


if __name__ == '__main__':
    main()
