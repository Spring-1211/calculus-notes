;(function(){
 const charts=all('#overview canvas')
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
   const X=t=>28+(w-46)*t/3, step=(b-1)/n
   const dx=b*b-1, err=(b-1)*step, fmt=x=>Number(x.toFixed(4))
   end.nextElementSibling.textContent=b.toFixed(2)+' 秒'
   parts.nextElementSibling.textContent=n+' 段'
   for(const top of [0,h/2]){
    const Y=y=>top+h/2-28-y*(h/2-63)/(top?6:9)
    const point=(x,y)=>[X(x),Y(y)]
    const seg=(x,y,u,v,col=axis,width=1,dash=[])=>path([point(x,y),point(u,v)],col,width,dash)
    text(4,top+16,top?'速度（米／秒）':'位置（米）',soft,'left')
    text(w-5,top+16,b===1?(top?'瞬时速度 2':'切线斜率 2'):(top?'平均高度 ':'弦斜率 ')+fmt(1+b),o,'right')
    seg(0,0,3,0);seg(0,0,0,top?6:9)
    for(const t of [0,1,2,3])text(X(t),Y(0)+18,t)
    if(top){
     path([point(1,0),point(1,2),point(b,2*b),point(b,0)],g,0,[],.12)
     for(let i=0;i<n&&step;i++){
      const l=1+i*step,r=l+step
      const rect=[point(l,0),point(l,2*l),point(r,2*l),point(r,0)]
      path(rect,g,0,[],.15);path(rect,g,1)
     }
     seg(0,0,3,6,g,2.5)
     seg(1,1+b,b,1+b,o,2,[5,3])
     dot(...point((1+b)/2,1+b),o)
    }else{
     path(samples(0,3,t=>point(t,t*t)))
     const m=(1+b)/2
     seg(1,1,b,b*b,o,1.9,[5,3])
     const l=m-.48,r=m+.48
     seg(l,m*(2*l-m),r,m*(2*r-m),o,2)
     dot(...point(m,m*m),o)
     seg(1,1,b,1,axis,1,[3,3]);seg(b,1,b,b*b,o,1.7)
    }
    dot(...point(1,top?2:1));dot(...point(b,top?2*b:b*b),o)
   }
   const label='位移 '+fmt(dx)+' 米　·　面积 '+fmt(dx)
   q('#ov-values').textContent=label
   const note=b===1?'两点重合时，割线斜率没有定义。它的极限是 2。':'上图橙色切线与虚线弦平行，下图橙点标出平均高度。左端点矩形和为 '+fmt(dx-err)+'，少算了 '+(err<.0001?'不到 0.0001':fmt(err))+' 米。'
   q('#ov-note').textContent=note
   el.setAttribute('aria-label',label+'。'+note)
   return
  }
  const k=el.dataset.ov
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
  if(['local','sum','extreme','ftc'].includes(k)){
   if(k==='sum'||k==='ftc')area(wave,-.75,.56,-.92,g)
   if(k==='ftc')area(wave,.56,.72,-.92,o)
   if(k==='extreme')for(const y of [.69,-.61,0])line(-1,y,1,y,y?axis:o,1,dash)
   else line(-1,-.92,1,-.92)
   graph(wave)
   if(k==='local'){
    const slope=1.95*Math.cos(.4)
    line(-.53,wave(0)-.53*slope,.36,wave(0)+.36*slope,o,2)
    mark(0,wave(0))
   }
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
 const observer=new ResizeObserver(entries=>entries.forEach(e=>render(e.target)))
 charts.forEach(el=>observer.observe(el))
 q('#theme').addEventListener('click',()=>charts.forEach(render))
 for(const input of all('.ov-lab input'))input.oninput=()=>render(q('#ov-motion'))
})()
