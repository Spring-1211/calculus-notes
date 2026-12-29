const q=s=>document.querySelector(s), all=s=>Array.from(document.querySelectorAll(s))
const modes=[
 ['连续性与增量','横向增量',-2,3,.01,1.1,'Δx'],
 ['从割线到切线','横向增量',-1.2,3,.01,2.3,'Δx'],
 ['原函数族','积分常数',-3,3,.1,2,'C'],
 ['黎曼和与曲边面积','等分区间数',2,100,1,12,'n'],
 ['变上限积分','积分上限',1.1,5.7,.01,4.5,'b']]
const symbols=new Map(['x','y','O','a','b','x₀','f(x)','F(x)','C','n','Δx','f(x₀)','Sₙ','I','Φ(b)','Φ′(b)=f(b)','F(x) + C','≈','=','Δy'].map((s,j)=>[s,q('#glyphs').content.children[j]]))
const glyph=s=>symbols.get(s).cloneNode(true)
const f=x=>1.9+Math.sin(1.2*x-1)+.14*x,F=x=>1.9*x-Math.cos(1.2*x-1)/1.2+.07*x*x
function initFormula(section,mode){
 const find=s=>section.querySelector(s)
 const canvas=find('canvas'),c=canvas.getContext('2d'),input=find('input')
 const [title,param,min,max,step,value]=modes[mode]
 find('.param').textContent=param
 Object.assign(input,{min,max,step,value})
 canvas.setAttribute('aria-describedby',find('.guide').id)
 function draw(){
 if(!canvas.clientWidth)return
 const w=canvas.clientWidth,h=canvas.clientHeight,d=Math.max(devicePixelRatio,2)
 canvas.width=w*d;canvas.height=h*d;c.scale(d,d)
 const color=n=>getComputedStyle(document.documentElement).getPropertyValue('--'+n)
 const blue=color('blue'),gold=color('warm'),gray=color('soft'),axis=color('axis')
 const v=+input.value, X=x=>24+(w-40)*x/6.35,Y=y=>mode===2?h*.76-y*h/25:h-29-y*(h-38)/4.5
 const line=(x,y,u,z,col=axis,t=1,dash=[])=>{
 c.strokeStyle=col;c.lineWidth=t;c.setLineDash(dash);c.beginPath();c.moveTo(X(x),Y(y));c.lineTo(X(u),Y(z));c.stroke();c.setLineDash([])}
 const marks=find('.marks')
 marks.replaceChildren()
 function text(s,x,y,col=gray,dx=0,dy=0){
 const label=glyph(s)
 Object.assign(label.style,{left:X(x)+dx+'px',top:Y(y)+dy-5+'px',color:col})
 marks.append(label)
 }
 function dot(x,y,col=blue){c.beginPath();c.arc(X(x),Y(y),3.8,0,7);c.fillStyle=col;c.fill();c.strokeStyle=color('sheet');c.lineWidth=1.5;c.stroke()}
 function curve(fn,col=blue,t=2.6){
 c.beginPath();for(let j=0;j<=320;j++)c.lineTo(X(j*.019),Y(fn(j*.019)))
 c.strokeStyle=col;c.lineWidth=t;c.stroke()}
 const grid=color('grid')
 for(let x=0;x<=6;x+=1)line(x,-6,x,22,grid)
 for(let y=-6;y<=20;y+=mode===2?2:1)line(-1,y,7,y,grid)
 let info=''
 const caption=mode===0&&!v?5:mode===1&&!v?6:mode===2&&!v?7:mode
 section.querySelectorAll('.guide>span').forEach((s,j)=>s.hidden=j!==Number(caption>=5))
 if(mode>=3){
 const b=mode===3?5.5:v,n=mode===3?v:200,step=(b-1)/n
 let sum=0
 c.fillStyle=blue;c.strokeStyle=blue;c.lineWidth=1
 if(mode===3)for(let i=0;i<n;i++){
 const x=1+i*step,y=f(x+step/2),r=[X(x),Y(y),X(x+step)-X(x),Y(0)-Y(y)]
 sum+=y*step;c.globalAlpha=.17;c.fillRect(...r)
 if(mode===3){c.globalAlpha=Math.min(.46,10/n);c.strokeRect(...r)}
 }
 c.globalAlpha=1
 if(mode===4){
 c.beginPath();c.moveTo(X(1),Y(0))
 for(let j=0;j<=400;j++){const x=1+(b-1)*j/400;c.lineTo(X(x),Y(f(x)))}
 c.lineTo(X(b),Y(0));c.closePath();c.globalAlpha=.17;c.fill();c.globalAlpha=1
 line(1,0,1,f(1),blue,1);line(b,0,b,f(b),gold,2)
 }
 text('a',1,0,gray,0,19);text('b',b,0,mode===4?gold:gray,b<1.34?10:0,19)
 info=mode===3?'Sₙ ≈ '+sum.toFixed(6)+'     I ≈ '+(F(b)-F(1)).toFixed(6):'Φ(b) ≈ '+(F(b)-F(1)).toFixed(3)+'     Φ′(b)=f(b) ≈ '+f(b).toFixed(3)
 }
 line(-.4,0,6.35,0);line(0,-7,0,22)
 const top=(Y(0)-9)/(Y(0)-Y(1))
 for(let s of [-1,1]){line(6.35,0,6.23,6*s/(Y(0)-Y(1)));line(0,top,5*s/(X(1)-X(0)),top-7/(Y(0)-Y(1)))}
 text('x',6.35,0,gray,0,17);text('y',0,mode===2?17:4.23,gray,-12);text('O',0,0,gray,-11,16)
 if(mode===2){
 for(let j=-3;j<=3;j++){c.globalAlpha=.14;curve(x=>F(x)+j,gray,1)}
 c.globalAlpha=1;curve(F,blue,2);curve(x=>F(x)+v,gold)
 info='F(x) + C'
 }else{
 curve(f)
 if(mode===3&&v<=28)for(let j=0;j<v;j++){const x=1+(j+.5)*4.5/v;dot(x,f(x),gold)}
 text('f(x)',5.88,f(5.88),blue,-2,-16)
 if(mode===0){
 const a=2.5,x=a+v,dy=f(x)-f(a)
 for(const t of v?[a,x]:[a]){
 const col=t===a?blue:gold
 line(t,0,t,f(t),col,1,[4,4]);line(0,f(t),t,f(t),col,1,[4,4]);dot(t,f(t),col)
 }
 text('x₀',a,0,blue,0,19);if(Math.abs(X(x)-X(a))>25)text('x',x,0,gold,0,19)
 info=(v?'Δy ≈ '+dy.toFixed(3):'Δy = 0')+'     f(x₀) ≈ '+f(a).toFixed(3)
 }
 if(mode===1){
 const a=1.6,m=1.2*Math.cos(1.2*a-1)+.14,r=v?(f(a+v)-f(a))/v:m
 const slope=(k,col,dash)=>line(0,f(a)-a*k,5.4,f(a)+(5.4-a)*k,col,1.8,dash)
 if(v)slope(r,gold,[6,4]);slope(m,blue,[]);dot(a,f(a));if(v)dot(a+v,f(a+v),gold)
 info=(v?'割线 '+r.toFixed(3)+'     ':'')+'切线 '+m.toFixed(3)
 }
 if(mode===4)dot(v,f(v),gold)
 }
 const readout=find('.readout')
 readout.replaceChildren()
 for(const part of info.split('     ')){
 const box=document.createElement('span')
 if(symbols.has(part)){
 box.className='varying'
 box.append(glyph(part))
 }
 else{
 const [key,number]=part.split(/ (?:[≈=] )?(?=[0-9-])/)
 box.className=['f(x₀)','切线','I'].includes(key)?'reference':'varying'
 box.append(symbols.has(key)?glyph(key):key+'斜率',glyph(part.includes(' = ')?'=':'≈'),number.replace('-','−'))
 }
 readout.append(box)
 }
 find('output').replaceChildren(glyph(modes[mode][6]),glyph('='),String(v).replace('-','−'))
 canvas.setAttribute('aria-label',modes[mode][0]+' '+info)

}

 input.oninput=draw
 find('.reset').onclick=()=>{input.value=value;draw()}
 new ResizeObserver(draw).observe(canvas)
 q('#theme').addEventListener('click',draw)
 draw()
}
const drawer=q('#drawer'),ref=q('#reference'),lessons=q('#lessons')
let pages=[],catalogMode=null
function catalog(reference){
 if(reference===catalogMode)return
 catalogMode=reference
 pages=all(reference?'#reference article':'#lessons article')
 current=-1
 for(const host of [drawer,q('#rail')]){
 host.replaceChildren(q('#catalog').content.cloneNode(true))
 if(reference){
 host.querySelector('strong').textContent='常见公式'
 host.querySelectorAll('small,[data-i]').forEach(e=>e.remove())
 pages.forEach((p,i)=>{
 const btn=document.createElement('button')
 btn.dataset.i=i
 const num=document.createElement('i')
 num.textContent='0'+(i+1)
 btn.append(num,p.querySelector('h2').textContent)
 host.append(btn)
 })
 }
 }
 drawer.setAttribute('aria-label',reference?'公式目录':'章节目录')
 q('#drawer .bar button').onclick=()=>drawer.close()
 all('[data-i]').forEach(b=>b.onclick=()=>go(pages[+b.dataset.i].id))
}

q('#menu').onclick=()=>drawer.showModal()

drawer.onclick=e=>{if(e.clientX>drawer.offsetWidth)drawer.close()}
const navLinks=all('nav a')
const formulaPage=q('#formulas'),methodPage=q('#ideas'),storyPage=q('#story')
let current=-1
function highlight(){
 if(methodPage.hidden)return
 const y=innerHeight+scrollY>=document.documentElement.scrollHeight-2?Infinity:Math.min(205,innerHeight*.32)
 const index=Math.max(0,pages.findLastIndex(el=>el.getBoundingClientRect().top<=y))
 if(current===index)return
 current=index
 all('[data-i]').forEach(b=>b.setAttribute('aria-current',+b.dataset.i===index?'page':'false'))
 q('#mobilebar span').textContent='0'+(index+1)+' / 0'+pages.length
 const rail=q('#rail'),active=rail.querySelector('[aria-current=page]')
 if(rail.clientHeight){
 const rel=active.getBoundingClientRect().top-rail.getBoundingClientRect().top
 if(rel<0||rel+active.offsetHeight>rail.clientHeight)rail.scrollTop+=rel-rail.clientHeight/2
 }
}
const home=location.pathname.endsWith('/reference.html')?'reference':location.pathname.endsWith('/methods.html')?'ideas':'overview'
history.scrollRestoration='manual'
document.addEventListener('click',event=>{
 const link=event.target.closest('a[href^="#"]')
 if(link&&!event.defaultPrevented)history.replaceState({readingY:scrollY},'')
})
function route(){
 const id=location.hash.slice(1)||home
 const target=document.getElementById(id==='top'?'overview':id)||document.getElementById(home)
 const reference=ref.contains(target)
 const methods=methodPage.contains(target)
 const story=storyPage.contains(target)
 if(story){
  for(let node=target;node!==storyPage;node=node.parentElement){
   if(node.tagName==='DETAILS')node.open=true
  }
 }
 const overview=q('#overview')
 overview.hidden=!overview.contains(target)
 const page=reference?ref:methods?methodPage:story?storyPage:overview.hidden?formulaPage:overview
 const active=navLinks.findIndex(link=>link.hash==='#'+page.id)
 storyPage.hidden=!story
 ref.hidden=!reference
 lessons.hidden=reference
 if(methods)catalog(reference)
 formulaPage.hidden=page!==formulaPage
 methodPage.hidden=!methods
 document.title=(story?'一个故事 · 三次测速':navLinks[active].textContent)+' · 一元微积分'
 navLinks.forEach((link,i)=>{
 link.classList.toggle('active',i===active)
 if(i===active)link.setAttribute('aria-current','page')
 else link.removeAttribute('aria-current')
 })
 if(history.state?.readingY!=null)window.scrollTo({top:history.state.readingY,behavior:'instant'})
 else if(target!==page)target.scrollIntoView({behavior:'instant'})
 else window.scrollTo({top:0,behavior:'instant'})
 highlight()
}
function go(id){
 if(drawer.open)drawer.close()
 if(location.hash!=='#'+id)history.replaceState({readingY:scrollY},'')
 if(location.hash==='#'+id){
  if(navLinks.some(link=>link.hash==='#'+id))window.scrollTo({top:0})
  else document.getElementById(id).scrollIntoView()
 }
 else location.hash=id
}

q('#back-top').onclick=e=>{e.preventDefault();go(q('nav a.active').hash.slice(1))}
const feedback=q('#feedback'), sectionChoice=q('#feedback-section'), note=q('#feedback-text')
const notice=q('#feedback-status'), share=q('#feedback-share')
const manual=q('#feedback-manual')
function clearNotice(){
 manual.hidden=true
 manual.value=''
 notice.textContent=''
}
q('#feedback-open').onclick=()=>{
 if(!note.value.trim())sectionChoice.selectedIndex=navLinks.findIndex(link=>link.classList.contains('active'))
 clearNotice()
 feedback.showModal()
}
q('#feedback-close').onclick=()=>feedback.close()
q('#feedback-copy').oninput=()=>{clearNotice();note.setCustomValidity('')}
function feedbackText(){
 if(!note.value.trim()){
 note.setCustomValidity('请写下具体位置和问题。')
 note.reportValidity()
 return ''
 }
 return '一元微积分 · '+sectionChoice.value+'\n'+note.value.trim()
}
q('#feedback-copy').onsubmit=async e=>{
 e.preventDefault()
 const text=feedbackText()
 if(!text)return
 clearNotice()
 try{
 await navigator.clipboard.writeText(text)
 notice.textContent='已复制，请粘贴到聊天窗口发给老师。'
 }catch{
 manual.value=text
 manual.hidden=false
 notice.textContent='浏览器未允许自动复制。请复制下方完整反馈。'
 manual.focus()
 manual.select()
 }
}
share.hidden=typeof navigator.share!=='function'
share.onclick=async()=>{
 const text=feedbackText()
 if(!text)return
 clearNotice()
 try{await navigator.share({text})}
 catch(err){if(err.name!=='AbortError')notice.textContent='无法打开分享菜单，请复制反馈。'}
}
q('.brand').onclick=e=>{e.preventDefault();go('overview')}
window.addEventListener('scroll',highlight,{passive:true})
window.addEventListener('resize',highlight)
window.addEventListener('hashchange',route)
q('#theme').onclick=()=>document.documentElement.classList.toggle('dark')
function initReadingMode(){
 const root=document.documentElement,button=q('#fullscreen')
 const enter=root.requestFullscreen||root.webkitRequestFullscreen
 const leave=document.exitFullscreen||document.webkitExitFullscreen
 const supported=enter&&leave&&(document.fullscreenEnabled??document.webkitFullscreenEnabled??true)
 const active=()=>document.fullscreenElement||document.webkitFullscreenElement
 const focused=()=>root.classList.contains('focus-reading')
 function sync(){
  const full=!!active()
  if(full)root.classList.remove('focus-reading')
  const label=full?'退出全屏':focused()?'退出专注阅读':supported?'全屏阅读':'专注阅读'
  button.title=label
  button.setAttribute('aria-label',label)
  button.setAttribute('aria-pressed',String(full||focused()))
 }
 function focusMode(on){
  root.classList.toggle('focus-reading',on)
  sync()
 }
 button.onclick=async()=>{
  if(focused())return focusMode(false)
  if(!active()&&!supported)return focusMode(true)
  const exiting=!!active()
  try{
   if(exiting)await leave.call(document)
   else await enter.call(root)
  }catch{
   if(!exiting&&!active())focusMode(true)
  }
  sync()
 }
 for(const name of ['fullscreenchange','webkitfullscreenchange'])document.addEventListener(name,sync)
 for(const name of ['fullscreenerror','webkitfullscreenerror'])document.addEventListener(name,()=>{
  if(!active())focusMode(true)
 })
 document.addEventListener('keydown',e=>{
  if(e.key==='Escape'&&focused()&&!q('dialog[open]'))focusMode(false)
 })
 window.addEventListener('pageshow',sync)
 sync()
}
initReadingMode()
route()
all('.workspace').forEach(initFormula)
document.fonts.ready.then(()=>{if(!methodPage.hidden)highlight()})
let startTouch
q('nav').addEventListener('touchstart',e=>{
 startTouch=e.touches.length===1?e.touches[0]:null
},{passive:true})
q('nav').addEventListener('touchend',e=>{
 if(!startTouch)return
 const dx=e.changedTouches[0].clientX-startTouch.clientX
 const dy=e.changedTouches[0].clientY-startTouch.clientY
 startTouch=null
 if(Math.abs(dx)>32 && Math.abs(dx)>Math.abs(dy)*1.5){
  e.preventDefault()
  navLinks[navLinks.findIndex(l=>l.classList.contains('active'))+(dx<0?1:-1)]?.click()
 }
},{passive:false})
function diagram(el){
 const w=el.clientWidth,h=el.clientHeight
 if(!w)return
 const ctx=el.getContext('2d'),k=el.dataset.graph
 el.width=w*2;el.height=h*2;ctx.scale(2,2)
 const col=n=>getComputedStyle(document.documentElement).getPropertyValue('--'+n)
 const green=col('blue'),orange=col('warm'),gray=col('axis')
 if(el.closest('.insight'))return illustrate(el,ctx,k,w,h,green,orange,gray)
 if(k==='increment'){
 ctx.scale(w/600,h/374)
 function segment(x,y,x2,y2,color=gray,width=1.6,dashed=false){
 ctx.beginPath();ctx.moveTo(x,y);ctx.lineTo(x2,y2);ctx.strokeStyle=color;ctx.lineWidth=width
 ctx.setLineDash(dashed?[7,6]:[]);ctx.stroke();ctx.setLineDash([])
 }
 function head(x,y,r,color){
 ctx.save();ctx.translate(x,y);ctx.rotate(r);ctx.fillStyle=color
 ctx.beginPath();ctx.moveTo(0,0);ctx.lineTo(-11,4);ctx.lineTo(-11,-4);ctx.fill();ctx.restore()
 }
 function measure(x,y,end,color){
 segment(x,y,x,end,color,2.3)
 head(x,y,-Math.PI/2,color);head(x,end,Math.PI/2,color)
 }
 const ink=col('ink')
 segment(18,318,581,318);head(581,318,0,gray)
 segment(42,338,42,14);head(42,14,-Math.PI/2,gray)
 segment(212,263,212,318);segment(382,98,382,318)
 segment(212,263,382,263,green,2)
 segment(382,263,534,263,gray,1.3,true)
 segment(382,153,581,153,gray,1.3,true)
 segment(382,98,581,98,gray,1.3,true)
 ctx.beginPath()
 for(let j=0;j<=220;j++){const t=2.3*j/220;ctx.lineTo(42+170*t,318-55*t*t)}
 ctx.strokeStyle=green;ctx.lineWidth=3.4;ctx.stroke()
 segment(110,329,552,43,orange,2.9)
 measure(418,153,263,orange);measure(484,98,263,green);measure(505,98,153,ink)
 for(const [x,y,color] of [[212,263,ink],[382,153,orange],[382,98,green]]){
 ctx.fillStyle=color;ctx.beginPath();ctx.arc(x,y,4.3,0,7);ctx.fill()
 }
 return
 }
 if(k==='cauchy'){
 const end=+q('#cb').value
 const slope=(end**3-1)/(end**2-1),xi=2*slope/3
 const X=x=>27+x*(w-62)/(end**2), Y=y=>h-32-y*(h-70)/(end**3)
 const stroke=(x1,y1,x2,y2,col,width=1,dash=[])=>{
 ctx.beginPath();ctx.moveTo(X(x1),Y(y1));ctx.lineTo(X(x2),Y(y2))
 ctx.strokeStyle=col;ctx.lineWidth=width;ctx.setLineDash(dash);ctx.stroke();ctx.setLineDash([])}
 const mark=(s,x,y,dx,dy,color=green)=>{
 ctx.font='italic 16px Georgia';ctx.textAlign='center';ctx.fillStyle=color;ctx.fillText(s,X(x)+dx,Y(y)+dy)}
 stroke(0,0,end**2,0,gray);stroke(0,0,0,end**3,gray)
 mark('y = f(t)',0,end**3,7,-14);mark('x = g(t)',end**2,0,0,22)
 stroke(1,1,end**2,end**3,col('soft'),1.6,[6,4])
 ctx.beginPath()
 for(let j=0;j<=300;j++){const t=1+(end-1)*j/300;ctx.lineTo(X(t*t),Y(t**3))}
 ctx.strokeStyle=green;ctx.lineWidth=2.7;ctx.stroke()
 const tangent=x=>xi**3+slope*(x-xi**2)
 const left=xi**2*.42
 stroke(left,tangent(left),end**2,tangent(end**2),orange,2)
 stroke(xi**2,xi**3,xi**2,0,orange,1,[3,3])
 mark('g(ξ)',xi**2,0,0,22,orange)
 for(const [name,t,dx,dy,color] of [['A',1,-10,-9,green],['B',end,9,-9,orange],['M',xi,13,18,orange]]){
 ctx.fillStyle=color;ctx.beginPath();ctx.arc(X(t*t),Y(t**3),4.4,0,7);ctx.fill()
 mark(name,t*t,t**3,dx,dy,color)
 }
 q('#cb-value').textContent=end.toFixed(2)
 q('#ct').textContent=xi.toFixed(3);q('#cx').textContent=(xi**2).toFixed(3);q('#cs').textContent=slope.toFixed(3)
 return
 }
 const bounds=({infinite:[-1.5,1.5,-6,6],oscillate:[-.6,.6,-1.3,1.3],rolle:[-1.25,1.25,-.32,1.26],hole:[-4,4,-.4,1.3],remove:[-1,1,-.3,1.3],sin:[-3,3,-1.65,1.65],cos:[-2.3,2.3,-1.8,1.4],family:[-2,2,-1.5,5.5],linear:[-2,2,-4.5,4.5]})[k]||(['secant','tangent','mean'].includes(k)?[-.18,2.2,-.5,4.7]:[-1.2,1.2,-1.35,1.35])
 const [a,b,l,u]=bounds,X=x=>10+(w-20)*(x-a)/(b-a),Y=y=>9+(h-24)*(u-y)/(u-l)
 function plot(fn,left=a,right=b,color=green,style='curve'){
 ctx.beginPath()
 for(let j=0;j<=200;j++){let x=left+j*(right-left)/200;ctx.lineTo(X(x),Y(fn(x)))}
 if(style==='fill'){ctx.lineTo(X(right),Y(0));ctx.lineTo(X(left),Y(0));ctx.fillStyle=color;ctx.globalAlpha=.16;ctx.fill();ctx.globalAlpha=1;return}
 ctx.lineWidth=style==='curve'?2.3:1.5;ctx.strokeStyle=color;ctx.setLineDash(style==='dash'?[5,4]:[]);ctx.stroke();ctx.setLineDash([])
 }
 function dot(x,y,open=false,color=green){ctx.beginPath();ctx.arc(X(x),Y(y),3.6,0,7);ctx.strokeStyle=color;ctx.lineWidth=1.7;ctx.fillStyle=open?col('sheet'):color;ctx.fill();ctx.stroke()}
 function label(x,y,s){ctx.fillStyle=col('soft');ctx.font='13px Georgia';ctx.textAlign='center';ctx.fillText(s,X(x),Y(y)+14)}
 ctx.beginPath();ctx.moveTo(X(a),Y(0));ctx.lineTo(X(b),Y(0));ctx.moveTo(X(0),Y(l));ctx.lineTo(X(0),Y(u));ctx.strokeStyle=gray;ctx.lineWidth=.9;ctx.stroke()
 const sq=x=>x*x
 if(k==='infinite'){
 for(const sign of [-1,1])plot(x=>1/x,sign/6,sign*1.5)
 }
 if(k==='oscillate'){
 // Uniform phase steps resolve the dense oscillations on either side of zero.
 for(const sign of [-1,1]){
 ctx.beginPath()
 for(let phase=1/.6;phase<w;phase+=.06){
 ctx.lineTo(X(sign/phase),Y(sign*Math.sin(phase)))
 }
 ctx.strokeStyle=green;ctx.lineWidth=1.4;ctx.stroke()
 }
 }
 if(k==='rolle'){
 plot(sq,-1,1);plot(()=>1,-1,1,col('soft'),'dash')
 plot(()=>0,-.68,.68,orange,'thin')
  dot(-1,1);dot(1,1);dot(0,0,false,orange)
  label(-1,0,'−1');label(-10/(X(1)-X(0)),0,'0');label(1,0,'1')
 }
 if(k==='hole'||k==='remove'){plot(k==='hole'?x=>x?Math.sin(x)/x:1:sq);dot(0,k==='hole'?1:0,true);if(k==='remove')dot(0,1,false,orange)}
 if(k==='jump'||k==='step'){for(let v of [-1,1]){plot(()=>v,0,v);dot(0,v,true)}dot(0,0,false,orange)}
 if(k==='secant'||k==='tangent'||k==='mean'){
 const m=k==='mean'
 if(m)plot(x=>2*x,0,2,green,'fill')
 plot(m?x=>2*x:sq,0,2)
 if(k!=='tangent')plot(m?()=>2:x=>2*x,0,2,gray,'dash')
 if(!m)plot(x=>2*x-1,.3,2.1,orange,'thin')
 ctx.beginPath();ctx.moveTo(X(1),Y(0));ctx.lineTo(X(1),Y(m?2:1));ctx.strokeStyle=orange;ctx.lineWidth=1;ctx.stroke()
 if(m){label(-.13,2.28,'2');ctx.strokeStyle=orange;ctx.strokeRect(X(0),Y(2),X(2)-X(0),Y(0)-Y(2))}
 dot(1,m?2:1,false,orange);label(1,0,'1');label(2,0,'2')
 }
 if(k==='secant'){dot(0,0);dot(2,4)}
 if(k==='vee'||k==='corner'){plot(Math.abs,-1,1);if(k==='vee')plot(()=>1,-1,1,orange,'dash');dot(0,0)}
 if(k==='sin'||k==='cos'){plot(k==='sin'?Math.sin:Math.cos);plot(k==='sin'?x=>x-x**3/6:x=>1-x*x/2,a,b,orange,'dash')}
 if(k==='family'){for(const v of [-1,1])plot(x=>sq(x)+v,a,b,orange,'thin');plot(sq)}
 if(k==='linear')plot(x=>2*x)
 if(k==='signed'||k==='absolute'){
 const fn=k==='signed'?x=>x:Math.abs
 plot(fn,-1,0,k==='signed'?orange:green,'fill');plot(fn,0,1,green,'fill');plot(fn,-1,1)
 label(-1,0,'−1');label(1,0,'1')
 }
}
q('#cb').oninput=()=>diagram(q('[data-graph=cauchy]'))
const diagrams=all('[data-graph]')
const observer=new ResizeObserver(entries=>entries.forEach(e=>diagram(e.target)))
diagrams.forEach(el=>observer.observe(el))
q('#theme').addEventListener('click',()=>diagrams.forEach(diagram))
