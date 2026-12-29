from pathlib import Path
p=Path('mod/apktool.yml')
t=p.read_text()
assert t.count('versionCode: 38')==1 and t.count('versionName: 2.1.7')==1
p.write_text(t.replace('versionCode: 38','versionCode: 42').replace('versionName: 2.1.7','versionName: 2.1.11'))
