import os, re, struct, subprocess, sys, time, xml.etree.ElementTree as ET
from pathlib import Path
adb=[os.environ.get('ADB','adb'),'-s',os.environ.get('ANDROID_SERIAL','emulator-5560')]
def call(*args,timeout=30):
 return subprocess.check_output(adb+list(args),text=True,timeout=timeout,stderr=subprocess.STDOUT)
def key(code):
 call('shell','input','keyevent',code)
 time.sleep(.25)
def tree():
 call('shell','uiautomator','dump','/sdcard/offline-ui.xml',timeout=15)
 return list(ET.fromstring(call('exec-out','cat','/sdcard/offline-ui.xml',timeout=10)).iter('node'))
def resumed_activity(expected):
    def current():
        out=call('shell','dumpsys','activity','activities',timeout=15)
        lines=[line.strip() for line in out.splitlines() if 'mResumedActivity:' in line]
        return any('com.shomer.jstream/com.brochos.jstream.activity.'+expected in line for line in lines)
    end=time.monotonic()+15
    while time.monotonic()<end:
        if current():
            print('PASS: actual resumed activity',expected,flush=True)
            return
        time.sleep(1)
    raise AssertionError('expected resumed activity '+expected)
def printui(nodes):
 print('UI controls:',[(n.get('resource-id','').split('/')[-1],n.get('class','').split('.')[-1],n.get('focused'),n.get('selected')) for n in nodes if n.get('resource-id') or n.get('focused')=='true'],flush=True)
def wait(pred,label,seconds=90):
 end=time.monotonic()+seconds
 while time.monotonic()<end:
  try:n=tree()
  except (subprocess.SubprocessError,ET.ParseError) as e:
   print(type(e).__name__,flush=True);time.sleep(2);continue
  if pred(n):
   print('PASS:',label,flush=True); printui(n);return n
  time.sleep(2)
 try:printui(tree())
 except Exception:pass
 raise AssertionError('timeout '+label)
def matches(nodes,f):
 return [n for n in nodes if f(n)]
def rid(name):
 return lambda n:n.get('resource-id','').endswith('/'+name)
def txt(name):
 return lambda n:n.get('text','').strip().lower()==name.lower()
def has(nodes,f):return bool(matches(nodes,f))
def bounds(n):
 m=re.fullmatch(r'\[(\d+),(\d+)\]\[(\d+),(\d+)\]',n.get('bounds',''))
 return tuple(map(int,m.groups())) if m else None
def center(n):
 x=bounds(n)
 return ((x[0]+x[2])/2,(x[1]+x[3])/2) if x else None
def covers(outer,inner):
 a,b=bounds(outer),bounds(inner)
 return bool(a and b and a[0]<=b[0] and a[1]<=b[1] and a[2]>=b[2] and a[3]>=b[3])
def focus_is(nodes,f):
 for v in matches(nodes,f):
  if v.get('focused')=='true' or v.get('selected')=='true':return True
  # Native ListView/PopupMenu/Preference rows often focus a containing row,
  # not its exact title TextView. Do not mistake the entire focused list for the row.
  if any(x.get('selected')=='true' and x.get('package')==v.get('package')
         and not x.get('class','').endswith(('ListView','RecyclerView','ScrollView','ViewPager'))
         and covers(x,v) for x in nodes):return True
 return False
def focus(f,label,strict=False):
 def at_target(nodes):
  return any(f(v) and v.get('focused')=='true' for v in nodes) if strict else focus_is(nodes,f)
 n=tree()
 if at_target(n):
  print('PASS: exact focus/selection',label,flush=True);return
 visited=set(); deadline=time.monotonic()+60; steps=0
 while steps<20 and time.monotonic()<deadline:
  targets=matches(n,f)
  focused=[v for v in n if v.get('focused')=='true']
  selected=[v for v in n if v.get('selected')=='true']
  candidates=focused+selected
  cur=next((v for v in reversed(candidates) if center(v)),None)
  dest=next((v for v in targets if center(v)),None)
  directions=['DOWN','RIGHT','UP','LEFT']
  if cur is not None and dest is not None:
   x,y=center(cur);a,b=center(dest);dx,dy=a-x,b-y
   horizontal='RIGHT' if dx>=0 else 'LEFT';vertical='DOWN' if dy>=0 else 'UP'
   directions=([horizontal,vertical] if abs(dx)>abs(dy) else [vertical,horizontal])+directions
  sig=tuple((v.get('resource-id'),v.get('class'),v.get('bounds'),v.get('focused'),v.get('selected')) for v in candidates)
  direction=next((d for d in directions if (sig,d) not in visited),None)
  if direction is None:break
  visited.add((sig,direction));steps+=1
  print('Dpad:',label,direction,[(v.get('resource-id','').split('/')[-1],v.get('class','').split('.')[-1],v.get('bounds')) for v in focused],flush=True)
  key('KEYCODE_DPAD_'+direction);n=tree()
  if at_target(n):
   print('PASS: exact focus/selection',label,flush=True);return
 printui(n)
 raise AssertionError(f'cannot focus {label}, steps={steps}')
# Android 11 may interpose its legacy target-SDK permission review and its
# old-version warning before the app opens. Navigate only exact system-owned
# controls via physical D-pad; do not click/toggle permission rows or use pm grant.
def permission_continue(n):
 return (n.get('package')=='com.android.permissioncontroller'
         and n.get('resource-id')=='com.android.permissioncontroller:id/continue_button'
         and n.get('class')=='android.widget.Button' and txt('Continue')(n))
def old_version_ok(n):
 return (n.get('package')=='android' and n.get('resource-id')=='android:id/button1'
         and n.get('class')=='android.widget.Button' and txt('OK')(n))
def old_version_dialog(nodes):
 return has(nodes,old_version_ok) and any(
  n.get('package')=='android' and n.get('resource-id')=='android:id/message'
  and n.get('text','').strip().startswith('This app was built for an older version of Android')
  for n in nodes)
def app_yes(n):
 return n.get('package')=='com.shomer.jstream' and txt('Yes')(n)
def app_home(n):
 return n.get('package')=='com.shomer.jstream' and rid('mainContent')(n)
def initial_surface(nodes):
 return has(nodes,permission_continue) or old_version_dialog(nodes) or has(nodes,app_yes) or has(nodes,app_home)
handled=set()
for _ in range(4):
 nodes=wait(initial_surface,'Android system review/warning, app disclaimer or Home')
 if has(nodes,permission_continue):
  assert 'permissions' not in handled,'repeated Android permission review'
  handled.add('permissions')
  focus(permission_continue,'Android legacy permissions Continue (unchanged default permissions)',strict=True)
  key('KEYCODE_DPAD_CENTER')
  wait(lambda n:not has(n,permission_continue),'legacy permission review dismissed')
 elif old_version_dialog(nodes):
  assert 'warning' not in handled,'repeated Android old-version warning'
  handled.add('warning')
  focus(old_version_ok,'Android old-version warning OK',strict=True)
  key('KEYCODE_DPAD_CENTER')
  wait(lambda n:not old_version_dialog(n),'old-version warning dismissed')
 elif has(nodes,app_yes):
  assert 'disclaimer' not in handled,'repeated app disclaimer'
  handled.add('disclaimer')
  focus(app_yes,'JStream disclaimer Yes',strict=True)
  key('KEYCODE_DPAD_CENTER')
  wait(lambda n:not has(n,app_yes),'app disclaimer dismissed')
 else:
  break
def home_screen(n):
 return has(n,rid('mainContent')) and has(n,rid('playButton')) and has(n,rid('stationButton'))
def station_screen(n):
 return has(n,rid('qualityHigh')) and has(n,rid('qualityRadio')) and has(n,rid('pager'))
def menu_screen(n):
 return has(n,rid('shomerMenuPanel')) and not has(n,rid('pager'))
def no_actionbar(n):
 assert not any(rid(x)(v) for v in n for x in ('action_bar','action_bar_container','action_menu_presenter')), 'legacy top ActionBar visible'
def hint_only(n,ids):
 for name in ids:
  controls=matches(n,rid(name));assert len(controls)==1,name
  assert controls[0].get('focusable')=='false' and controls[0].get('clickable')=='false',name
def home_wait(label):
 n=wait(home_screen,label);resumed_activity('HomeActivity');no_actionbar(n)
 hint_only(n,('flipMenu','playButton','stationButton'))
 return n
def menu_wait(label):
 n=wait(menu_screen,label);resumed_activity('StationActivity');no_actionbar(n)
 hint_only(n,('itemRefresh','stationButton'))
 return n
def stations_wait(label):
 n=wait(station_screen,label);resumed_activity('StationActivity');no_actionbar(n)
 hint_only(n,('itemRefresh','stationButton'))
 return n
def open_menu():
 key('KEYCODE_SOFT_LEFT')
 return menu_wait('player left softkey opens Stations Menu tab')
home_wait('Home hint-only keypad surface')
if sys.argv[1:]==['--open-stations-only']:
 # Fresh-install catalog check: traverse the same legacy Android permission
 # review/warning and in-app disclaimer, then open Stations via its real key.
 # Never select a station; guest network is fenced by the calling test.
 key('KEYCODE_SOFT_RIGHT')
 stations_wait('station picker opens for catalog creation or upgrade')
 sys.exit(0)
assert not sys.argv[1:], 'unexpected keypad test argument'
# No station selected: the exact original Play behavior routes to the station picker.
# This checks physical OK without attempting any real playback.
key('KEYCODE_DPAD_CENTER')
stations_wait('player physical OK with no selected station opens picker')
key('KEYCODE_BACK')
home_wait('physical Back restores player')
key('KEYCODE_SOFT_RIGHT')
stations_wait('player right softkey opens Stations picker')
key('KEYCODE_SOFT_LEFT')
wait(lambda n:station_screen(n) and has(n,txt('Synthetic High')),'station left softkey Refresh and synthetic rows preserved')
key('KEYCODE_SOFT_RIGHT')
menu_wait('station right softkey opens Menu tab')
for name in ('Settings','Favorites','Share','Contact Us','Rate this App'):
 focus(txt(name),'D-pad reaches menu '+name)
# Do not activate external Share/Contact/Rate; verify they are reachable only.
key('KEYCODE_SOFT_RIGHT')
stations_wait('Menu right softkey returns previously selected category')
key('KEYCODE_SOFT_RIGHT')
menu_wait('Menu tab reopened')
key('KEYCODE_BACK')
stations_wait('Back from in-station menu retains station screen')
focus(rid('qualityRadio'),'Radio Quality');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Synthetic Radio')) and not has(n,txt('Synthetic High')),'exact synthetic Radio category')
focus(rid('qualityHigh'),'High Quality');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Synthetic High')) and not has(n,txt('Synthetic Radio')),'exact synthetic High category')
# Only synthetic closed-loopback rows exist. Select exact station using physical D-pad.
key('KEYCODE_DPAD_DOWN')
n=tree()
assert has(n,txt('Synthetic High')) and not has(n,txt('Synthetic Radio'))
if not focus_is(n,txt('Synthetic High')) and not any(v.get('focused')=='true' and v.get('class','').endswith('ListView') for v in n):
    focus(txt('Synthetic High'),'synthetic High station')
key('KEYCODE_DPAD_CENTER')
wait(lambda n:home_screen(n) and has(n,txt('Synthetic High')),'Home selected exact synthetic High station')
open_menu()
focus(txt('Favorites'),'Stations Menu Favorites');key('KEYCODE_DPAD_CENTER')
n=wait(lambda n:has(n,rid('fav1')) and has(n,rid('flipMenu')),'Favorites rows');no_actionbar(n);hint_only(n,('flipMenu',))
key('KEYCODE_SOFT_LEFT')
wait(lambda n:has(n,txt('Edit')),'Favorites native left softkey options')
focus(txt('Edit'),'Favorites Edit');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Editing Mode')),'Favorites edit mode')
focus(rid('fav1'),'Favorite slot one');key('KEYCODE_DPAD_CENTER')
stations_wait('Favorite station picker')
focus(rid('qualityRadio'),'Radio category in favorite picker');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Synthetic Radio')) and not has(n,txt('Synthetic High')),'exact synthetic Radio in favorite picker')
key('KEYCODE_DPAD_DOWN')
n=tree()
assert has(n,txt('Synthetic Radio')) and not has(n,txt('Synthetic High'))
if not focus_is(n,txt('Synthetic Radio')) and not any(v.get('focused')=='true' and v.get('class','').endswith('ListView') for v in n):
    focus(txt('Synthetic Radio'),'synthetic Radio favorite')
key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,rid('fav1')) and has(n,txt('Synthetic Radio')),'Favorite saved exact synthetic Radio station')
key('KEYCODE_SOFT_LEFT')
wait(lambda n:has(n,txt('Done')),'Favorites Done native menu option')
focus(txt('Done'),'Favorites Done');key('KEYCODE_DPAD_CENTER')
key('KEYCODE_SOFT_RIGHT')
menu_wait('Favorites right softkey restores Stations Menu')
focus(txt('Settings'),'Stations Menu Settings');key('KEYCODE_DPAD_CENTER')
nodes=wait(lambda n:any(n.get('class','').endswith('ListView') for n in n) and has(n,txt('Theme')),'Settings preference list')
no_actionbar(nodes)
def palette_is(mode):
 data=subprocess.check_output(adb+['exec-out','screencap'],timeout=15)
 if len(data)<12:return False
 w,h,fmt=struct.unpack_from('<III',data)
 if (w,h)!=(240,320) or fmt not in (1,2,3,5):raise AssertionError(f'unexpected raw display {w}x{h} format {fmt}')
 channels=3 if fmt==3 else 4
 size=w*h*channels
 if len(data)-size not in (12,16):raise AssertionError('unexpected screencap header')
 pixels=data[-size:]
 # Compare background/card pixels only, never emit or persist screenshots.
 rgb=bytes.fromhex('E2ECF7' if mode=='Light' else '0B0E13')
 if fmt==5:rgb=rgb[::-1]
 count=sum(pixels[i:i+3]==rgb for i in range(0,len(pixels),channels))
 print('Exact appearance background match',mode,count,flush=True)
 return count>=100
def palette_wait(mode):
 end=time.monotonic()+30
 while time.monotonic()<end:
  if palette_is(mode):return
  time.sleep(1)
 raise AssertionError('effective palette not observed '+mode)
def setting_screen(n):
 return has(n,txt('Theme')) and any(v.get('class','').endswith('ListView') for v in n)
def select_theme(choice,expected):
 focus(txt('Theme'),'Appearance Theme');key('KEYCODE_DPAD_CENTER')
 wait(lambda n:all(has(n,txt(t)) for t in ('Light','Dark','Follow system')),'native appearance chooser')
 focus(txt(choice),'Theme '+choice);key('KEYCODE_DPAD_CENTER')
 wait(lambda n:setting_screen(n) and not all(has(n,txt(t)) for t in ('Light','Dark','Follow system')),'Settings returned after theme choice')
 palette_wait(expected)
 n=tree()
 assert has(n,txt(choice)),f'persisted summary {choice} absent'
 assert focus_is(n,txt('Theme')),'Theme row focus lost on recreation'
 print('PASS: persisted appearance summary and restored native Theme focus',choice,flush=True)
def open_settings():
 open_menu()
 focus(txt('Settings'),'Stations Menu Settings');key('KEYCODE_DPAD_CENTER')
 n=wait(setting_screen,'Settings preference list');no_actionbar(n)
def settings_to_home(label):
 key('KEYCODE_SOFT_RIGHT')
 menu_wait('Settings right softkey returns to exact Stations Menu')
 key('KEYCODE_BACK')
 return home_wait(label)
# In isolated guest, verify actual effective theme changes through the same native menu.
call('shell','cmd','uimode','night','no')
select_theme('Dark','Dark')
settings_to_home('Home after Dark');palette_wait('Dark')
call('shell','am','force-stop','com.shomer.jstream')
call('shell','am','start','-W','-n','com.shomer.jstream/com.brochos.jstream.activity.HomeActivity')
home_wait('Home reopened with explicit Dark');palette_wait('Dark')
open_settings()
select_theme('Light','Light')
settings_to_home('Home after Light');palette_wait('Light')
open_settings()
select_theme('Follow system','Light')
call('shell','cmd','uimode','night','yes')
wait(setting_screen,'Settings recreated under actual system dark mode');palette_wait('Dark')
settings_to_home('Home follows system Dark');palette_wait('Dark')
call('shell','cmd','uimode','night','no')
home_wait('Home recreated under actual system light mode');palette_wait('Light')
open_settings()
assert has(tree(),txt('Follow system')),'theme choice did not persist'
focus(txt('Disclaimer'),'Settings Disclaimer');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Okay')),'original read-only disclaimer dialog')
focus(txt('Okay'),'Dismiss original disclaimer');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Disclaimer')) and not has(n,txt('Okay')),'Settings after disclaimer')
settings_to_home('Back from Settings through Stations Menu')
# MENU fallback maps same physical Left action. One longpress release must not
# leave multiple menu Activities: a single Back returns to Home.
call('shell','input','keyevent','--longpress','KEYCODE_MENU')
menu_wait('longpress MENU fallback opens once on matching release')
key('KEYCODE_BACK')
home_wait('single Back after longpress proves no duplicate menu activity')
print('PASS: Dark, Light, Follow system, process reopen and actual system theme transitions',flush=True)
print('PASS: native TCL left/right/OK, non-interactive footer hints, all visible Menu rows, original Favorites and Settings flows, no top ActionBar; synthetic-only selections',flush=True)
