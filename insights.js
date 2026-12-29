function illustrate(el,ctx,k,w,h,green,orange,gray){
 const input=el.parentElement.querySelector('input'),v=Number(input?.value)
 const L=k==='sequence'?43:33,R=w-31,T=31,B=h-33
 let X=x=>x,Y=y=>y
 const scale=(a,b,c,d)=>{X=x=>L+(R-L)*(x-a)/(b-a);Y=y=>B-(B-T)*(y-c)/(d-c)}
 function trace(points,col=green,thick=2.5,dash=false,fill=0){
 ctx.beginPath()
 points.forEach(([x,y],i)=>i?ctx.lineTo(X(x),Y(y)):ctx.moveTo(X(x),Y(y)))
 ctx.strokeStyle=col;ctx.setLineDash(dash?[5,5]:[]);ctx.lineWidth=thick
 if(fill){ctx.fillStyle=col;ctx.globalAlpha=fill;ctx.fill();ctx.globalAlpha=1}
 if(thick)ctx.stroke()
 }
 const line=(a,b,c,d,col=gray,dash=false,width=1)=>trace([[a,b],[c,d]],col,width,dash)
 const dot=(x,y,col=orange)=>{ctx.beginPath();ctx.arc(X(x),Y(y),4,0,7);ctx.fillStyle=col;ctx.fill()}
 const label=(s,x,y,dx=0,dy=0,col=green,align='center')=>{
 ctx.fillStyle=col;ctx.font='italic '+(w<420?14:16)+'px Georgia,serif'
 ctx.textAlign=align;ctx.textBaseline='middle';ctx.fillText(s,X(x)+dx,Y(y)+dy)}
 const samples=(fn,a,b)=>Array.from({length:201},(_,i)=>{const x=a+(b-a)*i/200;return [x,fn(x)]})
 const rectangle=(x,y,u,z,col,alpha=.13)=>trace([[x,y],[u,y],[u,z],[x,z]],col,0,false,alpha)
 const read=t=>el.parentElement.querySelector('output').textContent=t
 if(k==='order'){
 scale(-3.3,3.3,-2.25,2.25)
 line(-3.3,0,3.3,0);line(0,-2.25,0,2.25)
 const P=x=>{let p=x,t=x;for(let j=3;j<=v;j+=2){t*=-x*x/(j*(j-1));p+=t}return p}
 ctx.save();ctx.beginPath();ctx.rect(L,T,R-L,B-T);ctx.clip()
 trace(samples(Math.sin,-3.3,3.3));trace(samples(P,-3.3,3.3),orange,2,true)
 line(2,0,2,Math.max(P(2),Math.sin(2)),gray,true)
 ctx.beginPath();ctx.arc(X(2),Y(Math.sin(2)),5.5,0,7);ctx.fillStyle=green;ctx.fill();dot(2,P(2))
 ctx.restore()
 label('−π',-Math.PI,0,-10,-14);label('π',Math.PI,0,10,14);label('2',2,0,0,14,orange)
 read('n = '+v+'    误差 '+Math.abs(P(2)-Math.sin(2)).toFixed(5))
 }
 if(k==='parts'){
 const size=Math.min(R-L,B-T+14)
 X=t=>w/2+size*(t-.5);Y=t=>h/2+size*(.5-t)
 const arc=samples(x=>x*x,0,1)
 trace([[0,1],...arc],orange,0,false,.16);trace([[1,0],...arc],green,0,false,.16)
 for(let i=0;i<=1;i++){line(0,i,1,i);line(i,0,i,1)}
 rectangle(.78,0,.85,.815**2,green,.46);rectangle(0,.66,Math.sqrt(.695),.73,orange,.46)
 trace(arc);label('v',0,1,-14,-5);label('u',1,0,14,5)
 label('1',1,0,0,14);label('1',0,1,0,-13)
 label('u dv',.35,.82,0,0,orange);label('v du',.58,.16)
 }
 if(k==='sequence'){
 scale(1,24,0,1)
 rectangle(1,1-v,24,1,green)
 line(1,1,24,1,green,true);line(1,1-v,24,1-v,orange,true);line(1,0,24,0)
 label('1',1,1,-13);label('1 − ε',1,1-v,-4,7,orange,'right')
 // The slider uses hundredths. A point on the lower boundary is excluded.
 const first=Math.floor(100/Math.round(100*v))+1
 for(let i=1;i<=24;i++){const y=1-1/i;line(i,0,i,y,gray,false,.5);dot(i,y,i>=first?orange:green)}
 line(first,0,first,1-1/first,orange,true,1.4)
 label(String(first),first,0,0,16,orange)
 const note='从第 '+first+' 项起，每一项与 1 的距离都小于 '+v.toFixed(2)+'。'
 q('#seq-note').textContent=note+'数列只增不减，又始终小于 1，所以后面的项都留在阴影内。'
 el.setAttribute('aria-label',note+'第一个橙点标出第 '+first+' 项。')
 label('1',1,0,0,16);label('n',24,0,14,0);read('ε = '+v.toFixed(2))
 }
 if(k==='growth'){
 scale(1,50,1.96,2.72)
 const fn=x=>Math.pow(1+1/x,x)
 line(1,Math.E,50,Math.E,green,true);label('e',1,Math.E,-14)
 line(1,2,50,2);label('2',1,2,-14)
 for(let n=1;n<=50;n++){ctx.beginPath();ctx.arc(X(n),Y(fn(n)),2,0,7);ctx.fillStyle=green;ctx.fill()}
 line(v,2,v,fn(v),orange,true);dot(v,fn(v));label('n',50,2,15)
 label(String(v),v,2,0,17,orange);read('n = '+v+'    '+fn(v).toFixed(4)+' 元')
 }
 if(k==='sector'){
 // 3-4-5 triangle, with a common scale for both axes.
 const r=Math.min((h-48)*.75,(w-100)/1.08), angle=Math.atan2(4,3)
 X=a=>(w-r-38)/2+a*r;Y=b=>h-29-b*r
 const arc=Array.from({length:81},(_,i)=>[Math.cos(angle*i/80),Math.sin(angle*i/80)])
 const ink=getComputedStyle(el).getPropertyValue('--ink')
 trace([[0,0],...arc],green,0,false,.075)
 line(0,0,1,0,gray,false,1.4);line(0,0,1,4/3,gray,false,1.5)
 const d=8/r
 trace([[.6-d,0],[.6-d,d],[.6,d]],gray,1.1)
 trace([[1-d,0],[1-d,d],[1,d]],gray,1.1)
 trace(arc,ink,2.2);line(.6,0,.6,.8,green,false,2.7);line(1,0,1,4/3,orange,false,2.7)
 trace(arc.map(([a,b])=>[a*.17,b*.17]),gray,1.2)
 label('O',0,0,-8,14,ink);label('H',.6,0,0,15,ink);label('A',1,0,0,15,ink)
 label('B',.6,.8,-11,-9,ink);label('T',1,4/3,7,-9,ink)
 label('1',.3,.4,-10,-7,ink);label('x',.22,.11,0,0,ink)
 label('x',Math.cos(.62),Math.sin(.62),10,-7,ink)
 function trig(name,x,y,dx,color){
  const size=w<420?16:18
  ctx.font=size+'px KaTeX_Main,serif';ctx.textAlign='left';ctx.fillStyle=color
  const left=X(x)+dx, base=Y(y)
  ctx.fillText(name,left,base)
  const width=ctx.measureText(name).width
  ctx.font='italic '+size+'px KaTeX_Main,serif'
  ctx.fillText('x',left+width+3,base)
 }
 trig('sin',.6,.33,w<290?-40:-46,green);trig('tan',1,2/3,10,orange)
 }
 if(k==='range'){
 scale(0,Math.PI,-1,1)
 line(0,0,Math.PI,0);line(0,-1,Math.PI,-1,green,true);line(0,1,Math.PI,1,green,true)
 label('M',0,1,-16);label('m',0,-1,-16)
 trace(samples(Math.cos,0,Math.PI))
 dot(0,1,green);dot(Math.PI,-1,green)
 const x=Math.acos(v);line(0,v,Math.PI,v,orange,false,2);dot(x,v)
 line(x,-1,x,v,orange,true);label('C',Math.PI,v,15,0,orange);label('ξ',x,-1,0,17,orange)
 read('C = '+v.toFixed(2))
 }
 if(k==='product'){
 scale(0,1.32,0,1.4)
 rectangle(0,0,1,1,green);rectangle(1,0,1.32,1,orange,.17);rectangle(0,1,1,1.4,orange,.17);rectangle(1,1,1.32,1.4,orange,.48)
 for(const x of [0,1,1.32])line(x,0,x,1.4,green)
 for(const y of [0,1,1.4])line(0,y,1.32,y,green)
 label('uv',.5,.5);label('v Δu',1.16,.5,0,0,orange);label('u Δv',.5,1.2,0,0,orange)
 label('u',.5,0,0,16);label('Δu',1.16,0,0,16,orange)
 label('v',0,.5,-16);label('Δv',0,1.2,-17,0,orange)
 }
 if(k==='hospital'){
 scale(0,3.1,0,1.75)
 const m=Math.log1p(v)/v,xi=1/m-1
 line(0,0,3.1,0);line(0,0,0,1.75)
 trace(samples(Math.log1p,0,3.1))
 line(0,0,v,Math.log1p(v),orange,true,2)
 line(v,0,v,Math.log1p(v),gray,true)
 const f=x=>Math.log1p(xi)+(x-xi)*m
 line(0,f(0),v,f(v),orange,false,1.7)
 dot(v,Math.log1p(v));dot(xi,f(xi));label('x',v,0,0,15,orange)
 label('ln (1 + x)',0,1.75,6,0,green,'left')
 read('x = '+v.toFixed(2))
 }
 if(k==='average'||k==='strip'){
 const avg=k==='average', a=avg?0:1,b=avg?v:1+v
 const mean=(a*a+a*b+b*b)/3, xi=Math.sqrt(mean), end=avg?3:2
 scale(0,end,0,end**2)
 line(0,0,end,0);line(0,0,0,end**2)
 const sq=x=>x*x
 const area=(a,b,level,col)=>trace([[a,level],...samples(sq,a,b),[b,level]],col,0,false,.21)
 if(avg){area(0,xi,mean,green);area(xi,b,mean,orange)}
 else{area(0,1,0,green);area(1,b,0,orange);line(0,1,1,1,green,true);label('1',0,1,-12)}
 line(a,0,a,avg?mean:1,green);line(b,0,b,b*b,orange)
 trace(samples(sq,0,end))
 line(0,mean,b,mean,orange,true,2);dot(xi,mean)
 label('t²',end,end**2,-20,0)
 if(avg){
 line(xi,0,xi,mean,orange,true);label('ξ',xi,0,0,15,orange)
 label('b',b,0,0,15,orange);read('b = '+v.toFixed(2)+'    均值 '+mean.toFixed(3))
 }else{
 label('x',1,0,-7,15);label('x + Δx',b,0,Math.min(4,w-X(b)-54),15,orange,'left')
 read('Δx = '+v.toFixed(2)+'    均值 '+mean.toFixed(3))
 }
 }
}
all('.insight input').forEach(input=>input.oninput=()=>diagram(input.closest('figure').querySelector('canvas')))
