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
def focus(f,label,strict=False):
 def at_target(nodes):
  return any(f(v) and v.get('focused')=='true' for v in nodes) if strict else focus_is(nodes,f)
 n=tree()
 if at_target(n):
  print('PASS: exact focus/selection',label,flush=True);return
 # Only actual D-pad directions, never taps. Re-sample after each step.
 for direction in ['KEYCODE_DPAD_DOWN']*7+['KEYCODE_DPAD_UP']*7+['KEYCODE_DPAD_RIGHT']*6+['KEYCODE_DPAD_LEFT']*6+['KEYCODE_DPAD_DOWN']*5:
  key(direction); n=tree()
  if at_target(n):
   print('PASS: exact focus/selection',label,flush=True);return
 printui(n)
 raise AssertionError('cannot focus '+label)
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
 return n.get('package')=='com.shomer.jstream' and rid('stationButton')(n)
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
