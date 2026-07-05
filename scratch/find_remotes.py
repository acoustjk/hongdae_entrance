import re

with open('hd0216.rbxlx', 'r', encoding='utf-8') as f:
    content = f.read()

pattern = re.compile(r'class="RemoteEvent".*?<string name="Name">(.*?)</string>', re.DOTALL)
for m in pattern.finditer(content):
    print(m.group(1))
