import os, subprocess, time, xml.etree.ElementTree as ET
from pathlib import Path
adb=[os.environ.get('ADB','adb'),'-s',os.environ.get('ANDROID_SERIAL','emulator-5560')]
def call(*args,timeout=30):
 return subprocess.check_output(adb+list(args),text=True,timeout=timeout,stderr=subprocess.STDOUT)
def key(code):
 call('shell','input','keyevent',code)
 time.sleep(.5)
def tree():
 call('shell','uiautomator','dump','/sdcard/offline-ui.xml',timeout=45)
 return list(ET.fromstring(call('exec-out','cat','/sdcard/offline-ui.xml')).iter('node'))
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
def focus_is(nodes,f):return any(f(n) and (n.get('focused')=='true' or n.get('selected')=='true') for n in nodes)
def focus(f,label):
 n=tree()
 if focus_is(n,f):
  print('PASS: exact focus/selection',label,flush=True);return
 # Only actual D-pad directions, never taps. Re-sample after each step.
 for direction in ['KEYCODE_DPAD_DOWN']*7+['KEYCODE_DPAD_UP']*7+['KEYCODE_DPAD_RIGHT']*6+['KEYCODE_DPAD_LEFT']*6+['KEYCODE_DPAD_DOWN']*5:
  key(direction); n=tree()
  if focus_is(n,f):
   print('PASS: exact focus/selection',label,flush=True);return
 printui(n)
 raise AssertionError('cannot focus '+label)
nodes=wait(lambda n:has(n,txt('Yes')) or has(n,rid('stationButton')),'first-run disclaimer or Home')
if has(nodes,txt('Yes')):
 focus(txt('Yes'),'disclaimer Yes');key('KEYCODE_DPAD_CENTER')
nodes=wait(lambda n:has(n,rid('stationButton')) and has(n,rid('flipMenu')) and has(n,rid('playButton')),'Home keypad surface')
focus(rid('playButton'),'Play (do not activate)')
focus(rid('stationButton'),'Stations');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,rid('qualityHigh')) and has(n,rid('qualityRadio')) and has(n,rid('flipMenu')),'Stations picker')
focus(rid('qualityRadio'),'Radio Quality');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Synthetic Radio')) and not has(n,txt('Synthetic High')),'exact synthetic Radio category')
focus(rid('qualityHigh'),'High Quality');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Synthetic High')) and not has(n,txt('Synthetic Radio')),'exact synthetic High category')
# Only synthetic closed-loopback rows exist. Navigate to the sole visible row;
# selecting a synthetic station may attempt a refused loopback connection, never
# a real protected stream. A native ListView can own focus instead of the child.
key('KEYCODE_DPAD_DOWN')
n=tree()
assert has(n,txt('Synthetic High')) and not has(n,txt('Synthetic Radio'))
if not focus_is(n,txt('Synthetic High')) and not any(v.get('focused')=='true' and v.get('class','').endswith('ListView') for v in n):
    focus(txt('Synthetic High'),'synthetic High station')
key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,rid('favButton')) and has(n,txt('Synthetic High')),'Home selected exact synthetic High station')
focus(rid('favButton'),'Favorites');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,rid('fav1')) and has(n,rid('flipMenu')),'Favorites rows')
focus(rid('flipMenu'),'Favorites Menu');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Edit')),'Favorites native options')
focus(txt('Edit'),'Favorites Edit');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Editing Mode')),'Favorites edit mode')
focus(rid('fav1'),'Favorite slot one');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,rid('qualityRadio')),'Favorite station picker')
focus(rid('qualityRadio'),'Radio category in favorite picker');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Synthetic Radio')) and not has(n,txt('Synthetic High')),'exact synthetic Radio in favorite picker')
key('KEYCODE_DPAD_DOWN')
n=tree()
assert has(n,txt('Synthetic Radio')) and not has(n,txt('Synthetic High'))
if not focus_is(n,txt('Synthetic Radio')) and not any(v.get('focused')=='true' and v.get('class','').endswith('ListView') for v in n):
    focus(txt('Synthetic Radio'),'synthetic Radio favorite')
key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,rid('fav1')) and has(n,txt('Synthetic Radio')),'Favorite saved exact synthetic Radio station')
focus(rid('flipMenu'),'Favorites Menu in edit mode');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Done')),'Favorites Done menu option')
focus(txt('Done'),'Favorites Done');key('KEYCODE_DPAD_CENTER')
key('KEYCODE_BACK')
wait(lambda n:has(n,rid('flipMenu')) and has(n,rid('stationButton')),'Home after favorites')
focus(rid('flipMenu'),'Home Menu');key('KEYCODE_DPAD_CENTER')
wait(lambda n:has(n,txt('Settings')),'Home Settings menu item')
focus(txt('Settings'),'Home Settings');key('KEYCODE_DPAD_CENTER')
nodes=wait(lambda n:any(n.get('class','').endswith('ListView') for n in n),'Settings preference list')
key('KEYCODE_DPAD_DOWN')
printui(tree())
key('KEYCODE_BACK')
wait(lambda n:has(n,rid('playButton')),'Back from Settings to Home')
print('PASS: navigation fixture completed with synthetic-only selection and no real station or media playback',flush=True)
