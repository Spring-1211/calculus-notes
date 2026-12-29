;(function(){
 const charts=all('canvas[data-ov],#ov-motion')
 function render(el){
  const w=el.clientWidth,h=el.clientHeight
  if(!w)return
  el.width=2*w;el.height=2*h
  const c=el.getContext('2d')
  c.scale(2,2)
  const [g,o,axis,soft,paper]=['blue','warm','axis','soft','sheet'].map(n=>getComputedStyle(el).getPropertyValue('--'+n))
  function path(pts,color=g,width=2.3,dash=[],fill=0){
   c.beginPath()
   for(const [x,y] of pts)c.lineTo(x,y)
   if(fill){c.fillStyle=color;c.globalAlpha=fill;c.fill();c.globalAlpha=1;return}
   c.strokeStyle=color;c.lineWidth=width;c.lineJoin='round';c.setLineDash(dash);c.stroke();c.setLineDash([])
  }
  function dot(x,y,col=g,r=3.5,open=false){
   c.beginPath();c.arc(x,y,r,0,7);c.fillStyle=open?paper:col;c.fill()
   c.strokeStyle=open?col:paper;c.lineWidth=1.5;c.stroke()
  }
  function text(x,y,s,col=soft,align='center'){
   c.fillStyle=col;c.font='13px sans-serif';c.textAlign=align;c.fillText(s,x,y)
  }
  function samples(a,b,fn,n=140){return Array.from({length:n+1},(_,i)=>fn(a+(b-a)*i/n))}
  if(el.id==='ov-motion'){
   const end=q('#ov-end'), parts=q('#ov-n'), b=+end.value,n=+parts.value
   const average=modes[1].getAttribute('aria-pressed')==='true'
   const X=t=>26+(w-42)*t/3, step=(b-1)/n, dx=b*b-1, err=(b-1)*step
   const fmt=x=>Number(x.toFixed(4))
   end.nextElementSibling.textContent=b.toFixed(2)+' 秒'
   parts.nextElementSibling.textContent=n+' 段'
   parts.closest('label').hidden=average
   for(const top of [0,h/2]){
    const Y=y=>top+h/2-26-y*(h/2-61)/(top?6:9)
    const pt=(x,y)=>[X(x),Y(y)]
    const seg=(x,y,u,v,col=axis,width=1,dash=[])=>path([pt(x,y),pt(u,v)],col,width,dash)
    const value=average?(b===1?(top?'瞬时速度 2':'切线斜率 2'):(top?'平均高度 ':'弦斜率 ')+fmt(1+b)):(top?'面积 ':'高度差 ')+fmt(dx)
    text(4,top+16,top?'速度（米／秒）':'位置（米）',soft,'left')
    text(w-5,top+16,value,o,'right')
    seg(0,0,3,0);seg(0,0,0,top?6:9)
    for(const t of [0,1,2,3])text(X(t),Y(0)+18,t)
    if(top){
     if(!average){
      path([pt(1,0),pt(1,2),pt(b,2*b),pt(b,0)],o,0,[],.17)
      for(let i=0;i<n&&step;i++){
       const l=1+i*step,r=l+step
       const rect=[pt(l,0),pt(l,2*l),pt(r,2*l),pt(r,0)]
       path(rect,g,0,[],.18);path(rect,g,1)
      }
     }else{
      seg(1,1+b,b,1+b,o,2,[5,3])
      dot(...pt((1+b)/2,1+b),o)
     }
     seg(0,0,3,6,g,2.5)
     seg(b,0,b,2*b,axis,1,[3,4])
    }else{
     path(samples(0,3,t=>pt(t,t*t)))
     if(average){
      const m=(1+b)/2,l=m-.48,r=m+.48
      seg(1,1,b,b*b,o,1.9,[5,3])
      seg(l,m*(2*l-m),r,m*(2*r-m),o,2)
      dot(...pt(m,m*m),o)
     }else{
      seg(1,1,b,1,axis,1,[3,3]);seg(b,1,b,b*b,o,2)
     }
    }
    dot(...pt(1,top?2:1));dot(...pt(b,top?2*b:b*b),o)
   }
   const label=average?(b===1?'瞬时速度 2 米／秒':'平均速度 '+fmt(b+1)+' 米／秒'):'位移 '+fmt(dx)+' 米'
   q('#ov-values').textContent=label
   const note=b===1?(average?'时间间隔为零，平均速度没有定义。它的极限是瞬时速度。':'起点和终点重合，位移为零。'):average?'位置图中虚线的斜率，等于速度图中虚线的高度。':'绿色矩形合计约 '+fmt(dx-err)+' 米，橙色部分是少算的位移。'
   q('#ov-note').textContent=note
   el.setAttribute('aria-label',label+'。'+note)
   return
  }
  const k=el.dataset.ov
  if(k==='flow'){
   const X=t=>34+t*(w-62)/4, Y=y=>h/2+6-y*(h-68)/8
   text(4,15,'净流量（升／分钟）',soft,'left')
   for(const [t,y,color] of [[0,4,g],[4,-4,o]]){
    path([[X(t),Y(0)],[X(t),Y(y)],[X(2),Y(0)]],color,0,[],.17)
    path([[X(t),Y(0)],[X(t),Y(y)]],color,1.4)
    path([[X(t),Y(y)],[X(2),Y(0)]],color,2.4)
    text(X(t?3.52:.48),Y(y*.36),t?'−4 升':'+4 升',color)
   }
   path([[X(0),Y(0)],[X(4),Y(0)]],axis,1)
   text(X(0)-9,Y(4)+4,'4',soft,'right')
   text(X(4)+4,Y(-4)+4,'−4',soft,'left')
   text(X(0),Y(0)+17,'0');text(X(2)-6,Y(0)+17,'2')
   text(X(4),Y(0)-8,'4 分钟')
   dot(X(2),Y(0),g)
   return
  }
  if(k==='log'){
   const X=t=>18+t*(w-38)/4.5,Y=y=>h-26-y*(h-58)
   for(const [l,r,color] of [[1,2,g],[2,4,o]]){
    path([[X(l),Y(0)],...samples(l,r,t=>[X(t),Y(1/t)]),[X(r),Y(0)]],color,0,[],.22)
    path([[X(l),Y(0)],[X(l),Y(1/l)]],color,1)
   }
   path([[X(0),10],[X(0),Y(0)],[X(4.5),Y(0)]],axis,1)
   path([[X(4),Y(0)],[X(4),Y(.25)]],o,1)
   path(samples(.85,4.4,t=>[X(t),Y(1/t)]))
   for(const t of [1,2,4])text(X(t),Y(0)+18,t)
   return
  }
  const X=x=>w/2+x*(w/2-16),Y=y=>h/2-y*(h/2-12)
  const pt=(x,y)=>[X(x),Y(y)]
  const line=(x,y,u,v,col=axis,d=1,dash=[])=>path([pt(x,y),pt(u,v)],col,d,dash)
  const graph=(fn,col=g,a=-1,b=1,dash=[])=>path(samples(a,b,x=>pt(x,fn(x))),col,2.2,dash)
  const area=(fn,a,b,base,col)=>path([pt(a,base),...samples(a,b,x=>pt(x,fn(x))),pt(b,base)],col,0,[],.18)
  const sq=x=>1.55*x*x-.8, wave=x=>.65*Math.sin(3*x+.4)+.04
  const dash=[5,4], mark=(x,y)=>dot(...pt(x,y),o)
  if(k==='local'||k==='sum'){
   // Map t in [0,3] to [-1,1]. Each plot uses its own vertical scale.
   const position=x=>-.9+.45*(x+1)**2, velocity=x=>.9*x
   line(-1,-.9,1,-.9);line(-1,-.9,-1,1)
   if(k==='local'){
    graph(position)
    const x=1/3
    line(-1/3,-.9,1,.7,o,2)
    mark(x,position(x))
   }else{
    area(velocity,-1/3,1,-.9,g)
    line(-1/3,-.9,-1/3,-.3,g);line(1,-.9,1,.9,g)
    graph(velocity)
    mark(1/3,velocity(1/3))
   }
   return
  }
  if(['extreme','ftc'].includes(k)){
   if(k==='ftc')area(wave,-.75,.56,-.92,g)
   if(k==='ftc')area(wave,.56,.72,-.92,o)
   if(k==='extreme')for(const y of [.69,-.61,0])line(-1,y,1,y,y?axis:o,1,dash)
   else line(-1,-.92,1,-.92)
   graph(wave)
   if(k==='extreme')for(const x of [(-Math.PI/2-.4)/3,(Math.PI/2-.4)/3])mark(x,wave(x))
   return
  }
  if(k==='chain'){
   for(let i=0;i<3;i++){
    const a=[.15,.3,.9][i],y=.68-.68*i
    line(-a,y,a,y,i===2?o:g,3);mark(-a,y);mark(a,y)
    text(w/2,Y(y)-6,['1','2','6'][i])
   }
   return
  }
  if(k==='sub'){
   for(let y of [-.65,.65])line(-1,y,1,y)
   for(let i=0;i<=5;i++){
    const x=i/5
    line(2*x-1,.65,2*x*x-1,-.65,g,1.5)
    mark(2*x*x-1,-.65)
   }
   text(w/2,Y(.65)-6,'x');text(w/2,Y(-.65)+16,'x²');return
  }
  if(k==='parts'){
   const d=h*.38
   const P=(x,y)=>[w/2+(2*x-1)*d,h/2-(2*y-1)*d]
   const curve=samples(0,1,x=>P(x,x*x))
   path([...curve,P(1,0)],g,0,[],.22);path([...curve,P(0,1)],o,0,[],.18)
   path([P(0,0),P(0,1),P(1,1),P(1,0),P(0,0)],axis,1);path(curve);return
  }
  if(['mvt','square','avg'].includes(k)){
   line(-1,-.8,1,-.8);line(0,-1,0,1)
   if(k==='avg'){
    area(sq,-1,1,1.55/3-.8,g)
    line(-1,1.55/3-.8,1,1.55/3-.8,o,1.8,dash)
   }else if(k==='mvt'){
    line(-.65,sq(-.65),.95,sq(.95),axis,1.7,dash)
    line(-.32,sq(.15)-.465*.47,.95,sq(.15)+.465*.8,o,2)
   }else line(-.85,-.8,.85,-.8,o,2)
   graph(sq)
   const x=k==='avg'?1/Math.sqrt(3):k==='mvt'?.15:0
   mark(x,sq(x));return
  }
  if(k==='dense'){
   for(const y of [-.6,.6]) for(let i=0;i<45;i++)dot(...pt(i/22-1,y),y>0?g:o,2.6)
   return
  }
  line(-1,0,1,0);line(0,-1,0,1)
  if(k==='ratio'){graph(x=>x*.8+.15*x*x);graph(x=>x*.4,o,-1,1,dash);mark(0,0)}
  if(k==='abs'){graph(Math.abs);mark(0,0)}
  if(k==='cube'){graph(x=>x**3);line(-.62,0,.62,0,o,2);mark(0,0)}
  if(k==='hole'){graph(x=>x?.19*Math.sin(4*x)/x:.76);dot(...pt(0,.76),g,4,true)}
  if(k==='taylor'){graph(x=>.82*Math.sin(2.4*x));graph(x=>.82*(2.4*x-(2.4*x)**3/6),o,-1,1,dash)}
  if(k==='pole')for(const s of [-1,1])graph(x=>.16/x,g,.16*s,s)
  if(k==='osc'||k==='ripple'){
   if(k==='ripple')for(const s of [-1,1])graph(x=>s*x*x,o,-1,1,dash)
   for(const s of [-1,1])path(samples(5,240,u=>pt(s*5/u,s*Math.sin(u)*(k==='osc'?.85:25/(u*u))),2000),g,1.5)
   if(k==='ripple')mark(0,0)
  }
 }
 const modes=all('.ov-modes button')
 modes.forEach(mode=>mode.onclick=()=>{
   modes.forEach(b=>b.setAttribute('aria-pressed',String(mode===b)))
   render(q('#ov-motion'))
 })
 const toggle=q('.ov-toc button'), links=all('#ov-links a')
 toggle.onclick=()=>toggle.setAttribute('aria-expanded',String(toggle.getAttribute('aria-expanded')!=='true'))
 links.forEach(link=>link.addEventListener('click',()=>toggle.setAttribute('aria-expanded','false')))
 let current=-1
 function track(){
   if(q('#overview').hidden)return
   const atEnd=scrollY+innerHeight>=document.documentElement.scrollHeight-2
   const index=atEnd?links.length-1:Math.max(0,links.findLastIndex(l=>q(l.hash).getBoundingClientRect().top<165))
   if(index===current)return
   current=index
   links.forEach((link,i)=>link.setAttribute('aria-current',i===index?'location':'false'))
 }
 window.addEventListener('scroll',track,{passive:true})
 window.addEventListener('hashchange',track)
 window.addEventListener('resize',track)
 track()
 const observer=new ResizeObserver(entries=>entries.forEach(e=>render(e.target)))
 charts.forEach(el=>observer.observe(el))
 q('#theme').addEventListener('click',()=>charts.forEach(render))
 for(const input of all('.ov-lab input'))input.oninput=()=>render(q('#ov-motion'))
})()
