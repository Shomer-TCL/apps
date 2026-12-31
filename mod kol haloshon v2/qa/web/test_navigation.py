"""Offline real Chromium semantic fixture. All requests fulfilled or aborted.
No provider content, credentials, media or external network access."""
from pathlib import Path
import os
from playwright.sync_api import sync_playwright
JS=(Path(__file__).parents[2]/"assets/shomer-keypad.js").read_text()
URL="https://www.kolhalashon.com/he/regularSite/home/app"
checks=0
def check(ok,label):
    global checks
    assert ok,label
    checks+=1
    print("PASS",label,flush=True)
def fixture(page,html):
    page.unroute("**/*")
    page.route("**/*",lambda route:route.fulfill(content_type="text/html",body=html) if route.request.url==URL else route.abort())
    page.goto(URL)
    page.evaluate(JS)
def go(page,op,arg=0,token=0):
    import json
    return json.loads(page.evaluate("(args)=>window.__shomerKeypad3.run(...args)",[op,arg,token,"#1b57b0"]))
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=os.environ.get("PLAYWRIGHT_CHROMIUM_EXECUTABLE"),headless=True)
    page=browser.new_page(viewport={"width":240,"height":232})
    page.route("**/*",lambda route:route.abort())
    fixture(page,"""<!doctype html><html dir=rtl><meta name=viewport content="width=device-width,initial-scale=1">
      <style>body{margin:4px}button,input,[role=button]{display:block;width:210px;height:35px;margin:4px;border:1px solid #888}</style>
      <button id=a onclick="window.hit='one'">First</button>
      <input id=q type=search placeholder="Search synthetic" value="PRIVATE_INPUT_FIXTURE">
      <div id=b role=button onclick="window.hit='role'">Role without tabindex</div>
      <a href="https://external.invalid/" id=out onclick="window.hit='outside'">External</a></html>""")
    check(go(page,"down")["selected"]=="button","first visible semantic button selected")
    check(page.evaluate("document.activeElement!==document.querySelector('#a')"),"movement does not focus provider controls")
    page.wait_for_timeout(50)
    check(page.evaluate("Array.from(document.documentElement.children).some(e=>e.style.pointerEvents==='none'&&e.getAttribute('aria-hidden')==='true'&&e.style.display==='block')"),"visible non-intercepting focus outline")
    check(go(page,"ok")["result"]=="delivered" and page.evaluate("window.hit")=="one","OK invokes existing click")
    check(go(page,"down")["selected"]=="search","next direction selects search")
    check(page.evaluate("document.activeElement.id!=='q'"),"mere selection does not enter edit mode")
    check(go(page,"down")["selected"]=="button","can pass search without trapping dpad")
    check(go(page,"ok")["result"]=="delivered" and page.evaluate("window.hit")=="role","role control works without DOM focus")
    check(go(page,"up")["selected"]=="search","reverse direction returns to search")
    check(go(page,"ok")["editing"] and page.evaluate("document.activeElement.id==='q'"),"explicit OK enters real edit mode")
    page.keyboard.press("End");page.keyboard.type("_typed")
    check(page.locator("#q").input_value().endswith("_typed"),"original text entry retained")
    check(go(page,"exit-edit")["result"]=="edit-exit" and page.evaluate("document.activeElement.id!=='q'"),"Done exits edit without losing text")
    check(page.locator("#q").input_value().endswith("_typed"),"typed data remains in provider field")
    check(go(page,"down")["selected"]=="button" and go(page,"down")["selected"]=="link","navigation remains available after edit")
    check(go(page,"ok")["result"]=="blocked" and page.evaluate("window.hit")=="role","external anchor never activated")
    ls=go(page,"controls")
    check("PRIVATE_INPUT_FIXTURE" not in str(ls) and "external.invalid" not in str(ls),"native chooser excludes input values and href")
    one=next(i for i in ls["controls"]["items"] if i["label"]=="First")
    check(go(page,"choose",one["i"],ls["controls"]["token"])["result"]=="delivered" and page.evaluate("window.hit")=="one","native chooser invokes original visible control")
    page.evaluate("document.querySelector('#a').remove()")
    check(go(page,"choose",one["i"],ls["controls"]["token"])["result"]=="stale","removed control cannot be activated from stale chooser")
    fixture(page,"""<!doctype html><html><meta name=viewport content="width=device-width,initial-scale=1"><style>
    body{margin:0}button{height:36px;width:215px;display:block;margin:2px}
    #drawer{position:fixed;inset:0;background:white;z-index:100}
    #pane{height:116px;overflow-y:auto}</style>
    <button id=back onclick="window.bad=1">Behind drawer</button>
    <div id=drawer role=dialog aria-modal=true><input type=search placeholder=Search style="height:32px"><button onclick="document.querySelector('#drawer').remove()">Close</button>
    <div id=pane><button onclick="window.hit=1">Item 1</button><button onclick="window.hit=2">Item 2</button><button onclick="window.hit=3">Item 3</button><button onclick="window.hit=4">Item 4</button><button onclick="window.hit=5">Item 5</button><button onclick="window.hit=6">Item 6</button><button onclick="window.hit=7">Item 7</button></div></div></html>""")
    st=go(page,"inspect")
    check(st["modal"] and st["scrolls"]>=1 and st["visible"]<st["total"],"true visible inventory detects inner scroll and modal")
    check(not any("Behind" in i["label"] for i in go(page,"controls")["controls"]["items"]),"covered background excluded")
    check(go(page,"down")["selected"]=="search","modal navigation starts with search without editing")
    check(go(page,"down")["selected"]=="button","can leave modal search")
    check(go(page,"down")["selected"]=="button","enters visible scroll list")
    for _ in range(9): go(page,"down")
    check(page.locator("#pane").evaluate("e=>e.scrollTop")>0,"down scrolls nested container, not just window")
    check(go(page,"ok")["result"]=="delivered" and page.evaluate("window.hit")>=4,"later nested item actually activated")
    check(page.evaluate("!window.bad"),"background button not clicked")
    old=go(page,"controls")["controls"]
    page.evaluate("history.pushState({},'', '/he/regularSite/search/app')")
    check(go(page,"inspect")["selected"]=="none","SPA route resets stale selection")
    check(go(page,"choose",0,old["token"])["result"]=="stale","chooser cannot activate on changed route")
    browser.close()
print(f"PASS {checks} offline Chromium navigation checks")
