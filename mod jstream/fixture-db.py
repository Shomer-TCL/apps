"""Create and verify an entirely synthetic station catalog, no remote URLs or media."""
from pathlib import Path
import sqlite3,sys
mode,path=sys.argv[1],Path(sys.argv[2])
rows=[
 ('fixture-high','Synthetic High','http://127.0.0.1:9/no-content-high',128,0),
 ('fixture-radio','Synthetic Radio','http://127.0.0.1:9/no-content-radio',32,0),
]
if mode=='create':
    assert not path.exists(), path
    with sqlite3.connect(path) as db:
        db.executescript('''
        CREATE TABLE stations(_id text primary key, name text not null, url text not null, kbps integer, lv integer);
        CREATE INDEX nameidx ON stations(name);
        CREATE TABLE favs(_id integer primary key, station text not null);
        PRAGMA user_version=3;
        ''')
        db.executemany('INSERT INTO stations VALUES (?,?,?,?,?)',rows)
elif mode!='verify':
    raise SystemExit('create or verify')
with sqlite3.connect(f'file:{path}?mode=ro',uri=True) as db:
    assert db.execute('PRAGMA user_version').fetchone()==(3,)
    assert db.execute('SELECT _id,name,url,kbps,lv FROM stations ORDER BY _id').fetchall()==rows
    assert db.execute('PRAGMA integrity_check').fetchone()==('ok',)
print('PASS: exact two-station synthetic DB, both URLs confined to closed loopback port 9.')
