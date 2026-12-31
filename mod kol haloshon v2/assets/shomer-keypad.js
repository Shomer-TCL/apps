/* App-owned semantic keypad adapter. No portal selectors, endpoint guesses,
 * URL construction, fetches, page text export, or new JS bridges. */
(function () {
  'use strict';
  const provider = url => {
    try {
      const u = new URL(url, location.href), h = u.hostname.toLowerCase();
      return /^(https?:)$/.test(u.protocol) && !u.username && !u.password &&
        (h === 'kolhalashon.com' || h.endsWith('.kolhalashon.com'));
    } catch (_) { return false; }
  };
  if (!provider(location.href)) return;
  if (window.__shomerKeypad3 && window.__shomerKeypad3.version === 3) return;
  const selector = 'a[href],button,input:not([type=hidden]),textarea,select,summary,[contenteditable]:not([contenteditable=false]),[role=button],[role=link],[role=searchbox],[role=menuitem],[role=tab],[role=checkbox],[role=radio],[role=switch],[role=option],[role=treeitem],[tabindex]';
  const modalSelector = 'dialog[open],[role=dialog][aria-modal=true],[role=alertdialog][aria-modal=true]';
  const LIMIT = 600, LIST_LIMIT = 80;
  let route = location.href, selected = null, editing = null, overlay = null, revision = 0, snapshot = [], scheduled = false, accent = '#1b57b0';
  const rect = e => e.getBoundingClientRect();
  const box = r => ({left:r.left,top:r.top,right:r.right,bottom:r.bottom});
  function intersection(a,b) {
    return {left: Math.max(a.left,b.left),top: Math.max(a.top,b.top),right: Math.min(a.right,b.right),bottom: Math.min(a.bottom,b.bottom)};
  }
  const area = r => Math.max(0,r.right-r.left)*Math.max(0,r.bottom-r.top);
  const center = r => ({x:(r.left+r.right)/2,y:(r.top+r.bottom)/2});
  const viewport = () => ({left:0,top:0,right:innerWidth,bottom:innerHeight});
  function scrollable(e,dx,dy) {
    const s=getComputedStyle(e);
    return !!((dx&&/auto|scroll|overlay/.test(s.overflowX)&&e.scrollWidth>e.clientWidth+2) ||
      (dy&&/auto|scroll|overlay/.test(s.overflowY)&&e.scrollHeight>e.clientHeight+2));
  }
  function clipping(e) {
    let r=box(rect(e));
    for(let p=e.parentElement;p&&p!==document.documentElement;p=p.parentElement){
      const s=getComputedStyle(p), q=rect(p);
      if(/hidden|clip|scroll|auto|overlay/.test(s.overflowX)){r.left=Math.max(r.left,q.left+p.clientLeft);r.right=Math.min(r.right,q.left+p.clientLeft+p.clientWidth);}
      if(/hidden|clip|scroll|auto|overlay/.test(s.overflowY)){r.top=Math.max(r.top,q.top+p.clientTop);r.bottom=Math.min(r.bottom,q.top+p.clientTop+p.clientHeight);}
    }
    return intersection(r,viewport());
  }
  function usable(e) {
    if (!e || !e.isConnected || typeof e.matches!=='function' || e.closest('[hidden],[aria-hidden=true],[inert],[disabled],[aria-disabled=true]')) return false;
    if (e.disabled || e.matches('input[type=hidden]')) return false;
    // Explicit semantic controls retain their original availability even if
    // sequential Tab is suppressed by the provider. A tabindex-only node must
    // actually participate in focus order.
    if (!e.matches('a[href],button,input,textarea,select,summary,[contenteditable]:not([contenteditable=false]),[role]') &&
        (e.tabIndex < 0 || !e.hasAttribute('tabindex'))) return false;
    for(let p=e;p&&p!==document.documentElement;p=p.parentElement){
      const s=getComputedStyle(p);
      if(s.display==='none'||s.visibility==='hidden'||s.visibility==='collapse'||Number(s.opacity)===0)return false;
    }
    let r=rect(e);return r.width>=2&&r.height>=2;
  }
  function reachable(e) {
    if(!usable(e))return false;
    const r=clipping(e);
    if(area(r)<4)return false;
    // Ignore controls covered by drawers/dialogs or clipped carousels. Probe
    // several interior points; never synthesize a click at these coordinates.
    const w=r.right-r.left,h=r.bottom-r.top;
    return [[.5,.5],[.2,.2],[.8,.2],[.2,.8],[.8,.8]].some(p=>{
      const hit=document.elementFromPoint(r.left+w*p[0],r.top+h*p[1]);
      return !!(hit&&(hit===e||e.contains(hit)));
    });
  }
  function visibleModal() {
    const m=Array.from(document.querySelectorAll(modalSelector)).filter(e=>{
      const st=getComputedStyle(e);
      return !e.closest('[hidden],[aria-hidden=true],[inert]')&&st.display!=='none'&&st.visibility!=='hidden'&&area(clipping(e))>4;
    });
    return m.pop()||null;
  }
  function frontPanel(){
    // A drawer need not have ARIA dialog semantics. For a prominent front
    // panel, require geometry and hit-test evidence, not a guessed site class:
    // partially covering most of the viewport, fixed/absolute and actually
    // frontmost at every sampled point inside its visible bounds.
    const total=innerWidth*innerHeight,hit=document.elementFromPoint(innerWidth/2,innerHeight/2);
    for(let p=hit;p&&p!==document.body&&p!==document.documentElement;p=p.parentElement){
      const st=getComputedStyle(p),r=clipping(p),ratio=total?area(r)/total:0;
      if(!/^(fixed|absolute)$/.test(st.position)||ratio<.58||ratio>.97||!p.querySelector(selector))continue;
      const allFront=[[.2,.2],[.5,.2],[.8,.2],[.2,.8],[.5,.8],[.8,.8]].every(q=>{
        const e=document.elementFromPoint(r.left+(r.right-r.left)*q[0],r.top+(r.bottom-r.top)*q[1]);
        return !!(e&&(e===p||p.contains(e)));
      });
      if(allFront)return p;
    }
    return null;
  }
  function scope(){const modal=visibleModal();if(modal)return {node:modal,mode:'modal'};const panel=frontPanel();return panel?{node:panel,mode:'panel'}:{node:document,mode:'page'};}
  function kind(e) {
    if(!e||typeof e.matches!=='function'||!e.matches(selector))return 'none';
    if(e.matches('input[type=search],[role=searchbox]'))return 'search';
    if(e.matches('input:not([type=button]):not([type=submit]):not([type=reset]):not([type=checkbox]):not([type=radio]):not([type=range]):not([type=file]):not([type=color]):not([type=image]),textarea,[contenteditable]:not([contenteditable=false])'))return 'edit';
    if(e.matches('select'))return 'select';
    if(e.matches('a[href],[role=link]'))return 'link';
    if(e.matches('button,input[type=button],input[type=submit],input[type=reset],summary,[role=button],[role=menuitem],[role=tab]'))return 'button';
    if(e.matches('[role=checkbox],[role=radio],[role=switch],input[type=checkbox],input[type=radio]'))return 'toggle';
    return 'control';
  }
  function candidates() {
    const current=scope();
    const raw=Array.from(current.node.querySelectorAll(selector)).slice(0,LIMIT);
    const all=raw.filter(usable);
    // Nested decorative tabindex/role nodes should not create two stops for
    // the same button, but retain explicitly nested independent controls.
    const filtered=all.filter(e=>!(kind(e)==='control'&&!e.matches('[role=option],[role=treeitem]')&&
      e.parentElement&&e.parentElement.closest('button,a[href],[role=button],[role=link]')));
    return {all:filtered, visible:filtered.filter(reachable), modal:current.mode==='modal',scope:current.mode,capped:raw.length===LIMIT};
  }
  function buildOverlay(){
    if(overlay&&overlay.isConnected)return;
    overlay=document.createElement('div');overlay.setAttribute('aria-hidden','true');
    overlay.style.cssText='position:fixed!important;pointer-events:none!important;z-index:2147483647!important;box-sizing:border-box!important;border-radius:4px!important;display:none!important;';
    document.documentElement.appendChild(overlay);
  }
  function hideOverlay(){if(overlay)overlay.style.setProperty('display','none','important');}
  function draw(){
    scheduled=false;
    if(!selected||editing||!selected.isConnected||!reachable(selected)){hideOverlay();return;}
    buildOverlay();const r=clipping(selected),s=overlay.style;
    s.setProperty('display','block','important');
    const inset=Math.min(1,Math.max(0,(r.right-r.left)/4));
    s.setProperty('left',(r.left+inset)+'px','important');s.setProperty('top',(r.top+inset)+'px','important');
    s.setProperty('width',Math.max(2,r.right-r.left-2*inset)+'px','important');
    s.setProperty('height',Math.max(2,r.bottom-r.top-2*inset)+'px','important');
    s.setProperty('border','3px solid '+accent,'important');s.setProperty('box-shadow','inset 0 0 0 1px white','important');
  }
  function scheduleDraw(){if(!scheduled){scheduled=true;requestAnimationFrame(draw);}}
  document.addEventListener('scroll',scheduleDraw,true);window.addEventListener('resize',scheduleDraw);
  document.addEventListener('pointerdown',function(event){
    if(!event.isTrusted||!event.target||typeof event.target.closest!=='function')return;
    const e=event.target.closest(selector);
    if(e&&['edit','search','select'].includes(kind(e)))setTimeout(()=>{
      if(document.activeElement===e&&usable(e)){selected=e;editing=e;hideOverlay();}
    },0);
  },true);
  function refreshRoute(){
    if(route!==location.href){route=location.href;selected=null;editing=null;snapshot=[];revision++;hideOverlay();}
    if(selected&&!usable(selected)){selected=null;hideOverlay();}
    if(editing&&(!usable(editing)||document.activeElement!==editing))editing=null;
  }
  function select(e){
    if(!e||!usable(e))return false;
    selected=e;editing=null;
    // Selection does not focus or click elements. In particular, simply
    // walking onto a search input must not open a drawer or trap the keypad.
    try{e.scrollIntoView({block:'nearest',inline:'nearest',behavior:'instant'});}catch(_){e.scrollIntoView(false);}
    scheduleDraw();return true;
  }
  function directionScore(from,to,dir) {
    const a=center(from),b=center(to),dx=b.x-a.x,dy=b.y-a.y;
    const horizontal=dir==='left'||dir==='right';
    const primary=dir==='left'?-dx:dir==='right'?dx:dir==='up'?-dy:dy;
    if(primary<=2)return Infinity;
    const cross=Math.abs(horizontal?dy:dx);
    const overlap=horizontal?Math.min(from.bottom,to.bottom)-Math.max(from.top,to.top):Math.min(from.right,to.right)-Math.max(from.left,to.left);
    return primary+cross*(overlap>0?.65:3)+Math.max(0,-overlap);
  }
  function bestVisible(visible,dir){
    const current=selected&&reachable(selected)?clipping(selected):null;
    if(!current) {
      const rtl=getComputedStyle(document.documentElement).direction==='rtl';
      return visible.slice().sort((a,b)=>{
        const x=clipping(a),y=clipping(b),d=x.top-y.top;
        return Math.abs(d)>8?d:rtl?y.right-x.right:x.left-y.left;
      })[dir==='up'?visible.length-1:0]||null;
    }
    let best=null,score=Infinity;
    for(const v of visible){if(v===selected)continue;const n=directionScore(current,clipping(v),dir);if(n<score){best=v;score=n;}}
    return best;
  }
  function scrollTarget(from,dx,dy){
    const current=scope(),modal=current.node===document?null:current.node;
    // Scroll the active nested panel before the document. Without selection,
    // use the frontmost central element or active modal as the starting point.
    let node=(from&&(!modal||modal.contains(from))?from:null)||document.elementFromPoint(innerWidth/2,innerHeight/2)||modal||document.body;
    for(let p=node;p&&p!==document.documentElement;p=p.parentElement){
      if(scrollable(p,dx,dy)){
        let l=p.scrollLeft,t=p.scrollTop;p.scrollBy({left:dx,top:dy,behavior:'instant'});
        if(p.scrollLeft!==l||p.scrollTop!==t)return true;
      }
      if(p===modal)return false;
    }
    if(modal)return false;
    const s=document.scrollingElement||document.documentElement;
    let l=s.scrollLeft,t=s.scrollTop;window.scrollBy({left:dx,top:dy,behavior:'instant'});
    return s.scrollLeft!==l||s.scrollTop!==t;
  }
  function move(dir){
    refreshRoute();
    // Provider may autofocus search during a route transition. It is only a
    // user edit after the explicit action, so do not let it swallow directions.
    if(editing)return 'editing';
    const active=document.activeElement;
    if(active&&kind(active)!=='none'&&['edit','search'].includes(kind(active)))active.blur();
    let c=candidates(),n=bestVisible(c.visible,dir);
    if(n&&select(n))return 'focus';
    const dx=dir==='left'?-Math.max(40,Math.floor(innerWidth*.7)):dir==='right'?Math.max(40,Math.floor(innerWidth*.7)):0;
    const dy=dir==='up'?-Math.max(40,Math.floor(innerHeight*.7)):dir==='down'?Math.max(40,Math.floor(innerHeight*.7)):0;
    const old=selected;
    if(scrollTarget(old,dx,dy)){
      c=candidates();n=bestVisible(c.visible,dir);
      if(n&&select(n))return 'scroll-focus';
      if(old&&!reachable(old)){selected=null;hideOverlay();}
      return 'scroll';
    }
    return c.visible.length?'edge':'none';
  }
  function allowClick(e){
    if(!e.matches('a[href]'))return true;
    const href=e.getAttribute('href')||'';
    if(href[0]==='#'||provider(e.href))return true;
    // Preserve provider-owned blob download anchors; external navigation and
    // executable URL schemes are intentionally not newly activated by keypad.
    if(e.hasAttribute('download')&&href.startsWith('blob:'))return provider(href.slice(5));
    return false;
  }
  function activate(e){
    refreshRoute();
    if(!e||!reachable(e))return 'stale';
    if(editing&&editing!==e)leaveEdit();selected=e;const role=kind(e);
    if(role==='edit'||role==='search'||role==='select'){
      // Focus only in response to explicit OK. The native side then releases
      // actual hardware text/caret keys to the original WebView.
      e.focus();
      if(document.activeElement!==e){scheduleDraw();return 'focus-failed';}
      editing=e;hideOverlay();return 'edit';
    }
    if(!allowClick(e))return 'blocked';
    // Use the existing provider handler, never construct a destination URL.
    // Delivery alone is not proof that the provider accomplished the action.
    e.click();scheduleDraw();
    return 'delivered';
  }
  function leaveEdit(){
    if(editing&&editing.isConnected)editing.blur();editing=null;scheduleDraw();return 'edit-exit';
  }
  function safeLabel(e) {
    // For the user-facing native chooser only; never in diagnostic samples.
    // Never read input values, href, id, data attributes or arbitrary HTML.
    const text=e.getAttribute('aria-label')||e.getAttribute('title')||
      (e.matches('input,textarea')?e.getAttribute('placeholder'):'')||
      (!e.matches('input,textarea,[contenteditable]')?(e.innerText||''):'');
    return (text||'').replace(/[\x00-\x1f\x7f]/g,' ').replace(/\s+/g,' ').trim().slice(0,96);
  }
  function listControls(){
    const c=candidates();snapshot=c.visible.slice(0,LIST_LIMIT);revision++;
    return {token:revision,items:snapshot.map((e,i)=>({i,kind:kind(e),label:safeLabel(e)}))};
  }
  function choose(index,token){
    if(token!==revision||!Number.isInteger(index)||index<0||index>=snapshot.length)return 'stale';
    return activate(snapshot[index]);
  }
  function search(){
    const c=candidates(),matches=c.visible.filter(e=>kind(e)==='search'||
      (kind(e)==='edit'&&!!e.closest('[role=search]')));
    if(matches.length!==1)return 'search-unavailable';
    return activate(matches[0]);
  }
  function state(result,detail){
    const rr=selected&&reachable(selected)?clipping(selected):null;
    const active=document.activeElement,roles={link:0,button:0,edit:0,search:0,select:0,toggle:0,control:0};
    const summary={result,selected:kind(selected),active:kind(active),editing:!!editing,selectedVisible:!!rr,
      width:innerWidth,height:innerHeight,scrollY:Math.round(window.scrollY),x:rr?Math.round(rr.left):-1,y:rr?Math.round(rr.top):-1};
    if(detail){
      const c=candidates();
      for(const e of c.visible)roles[kind(e)]++;
      let scrolls=0;const current=scope().node;
      for(const e of Array.from(current.querySelectorAll('*')).slice(0,1200))if(scrollable(e,1,1)&&area(clipping(e))>4)scrolls++;
      Object.assign(summary,{total:c.all.length,visible:c.visible.length,modal:c.modal,scope:c.scope,capped:c.capped,scrolls,roles,frames:document.querySelectorAll('iframe').length});
    }
    return summary;
  }
  window.__shomerKeypad3={version:3,run:function(op,arg,token,color){
    if(!provider(location.href))return JSON.stringify({result:'blocked'});
    try{
      refreshRoute();
      if(/^#[0-9a-f]{6}$/i.test(color||''))accent=color;
      let result='inspect',listing=null;
      if(['up','down','left','right'].includes(op))result=move(op);
      else if(op==='ok'){if(editing)result='editing';else if(selected&&reachable(selected))result=activate(selected);else result=select(bestVisible(candidates().visible,'down'))?'focus':'none';}
      else if(op==='exit-edit')result=leaveEdit();
      else if(op==='reset'){selected=null;editing=null;snapshot=[];revision++;hideOverlay();result='reset';}
      else if(op==='search')result=search();
      else if(op==='controls'){listing=listControls();result='controls';}
      else if(op==='choose')result=choose(arg,token);
      const out=state(result,op==='inspect'||op==='controls');if(listing)out.controls=listing;
      scheduleDraw();return JSON.stringify(out);
    }catch(_){return JSON.stringify({result:'error'});}
  }};
})();
