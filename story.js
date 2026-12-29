// Distances in metres, times in seconds. B accelerates only in the first half of each second.
;(() => {
  const speed = (car, t) => car ? 2*Math.floor(t) + Math.min(2, 4*(t%1)) : 2*t
  function distance(car, t) {
    if (!car) return t*t
    const n = Math.floor(t), u = t-n
    return n*n + n/2 + 2*n*u + (u < .5 ? 2*u*u : 2*u-.5)
  }
  if (typeof document === 'undefined') {
    module.exports = {speed,distance}
    return
  }
  const story = document.getElementById('story')
  const byId = id => document.getElementById(id)
  const fmt = (n, digits=3) => String(+n.toFixed(digits)).replace('-', '−')
  const val = id => +byId(id).value
  function setOutput(id, text) {
    byId(id).setAttribute('aria-valuetext',text)
    byId(id).nextElementSibling.textContent = text
  }
  function values(id, left, right) {
    const box = byId(id)
    if (!box.children.length) {
      for (const name of ['car-a','car-b']) {
        const span = document.createElement('span')
        span.className = name
        box.append(span)
      }
    }
    box.firstChild.textContent = left
    box.lastChild.textContent = right
  }

  function surface(el) {
    const w=el.clientWidth, h=el.clientHeight, scale=Math.max(2,devicePixelRatio)
    if(el.width!==Math.round(w*scale)) el.width=Math.round(w*scale)
    if(el.height!==Math.round(h*scale)) el.height=Math.round(h*scale)
    const c=el.getContext('2d')
    c.setTransform(scale,0,0,scale,0,0)
    c.clearRect(0,0,w,h)
    const style=getComputedStyle(story)
    const [a,b,ink,gray,axis,grid,paper] = ['blue','warm','ink','soft','axis','grid','paper'].map(n=>style.getPropertyValue('--'+n))
    function stroke(pts,color,thick=1,dash=[]) {
      c.beginPath()
      for(const [x,y] of pts) c.lineTo(x,y)
      c.lineJoin='round'
      c.strokeStyle=color
      c.lineWidth=thick
      c.setLineDash(dash)
      c.stroke()
      c.setLineDash([])
    }
    function shade(pts,color,opacity=.15) {
      c.beginPath()
      for(const [x,y] of pts) c.lineTo(x,y)
      c.fillStyle=color
      c.globalAlpha=opacity
      c.fill()
      c.globalAlpha=1
    }
    function label(x,y,str,color=gray,align='center',font=13) {
      c.textAlign=align
      c.textBaseline='middle'
      c.fillStyle=color
      c.font=font+'px -apple-system,"PingFang SC",sans-serif'
      c.fillText(str,x,y)
    }
    function dot(x,y,color,r=4) {
      c.beginPath()
      c.arc(x,y,r,0,Math.PI*2)
      c.fillStyle=color
      c.fill()
      c.strokeStyle=paper
      c.lineWidth=1.6
      c.stroke()
    }
    function axes(title,max,top=0,bottom=h,step=1) {
      const X=t=>30+(w-58)*t/2, Y=y=>bottom-30-(bottom-top-66)*y/max
      label(5,top+12,title,gray,'left')
      label(w-3,bottom-10,'秒',gray,'right')
      for(let i=0;i<=max;i+=step){
        stroke([[X(0),Y(i)],[X(2),Y(i)]],i?grid:axis)
        if(i)label(X(0)-9,Y(i),i,gray,'right')
      }
      for(let t=0;t<=2;t+=.5){
        stroke([[X(t),Y(0)],[X(t),Y(max)]],t?grid:axis)
        label(X(t),Y(0)+19,t)
      }
      const points=(fn,from=0,to=2)=>Array.from({length:81},(_,i)=>{
        const t=from+(to-from)*i/80
        return [X(t),Y(fn(t))]
      })
      function curve(fn,color,thick=2.5,dash=[]) {
        stroke(points(fn),color,thick,dash)
      }
      function line(x,y,u,v,color=axis,thick=1.5,dash=[]) {
        stroke([[X(x),Y(y)],[X(u),Y(v)]],color,thick,dash)
      }
      function tangent(t,y,k,span=.42) {
        const l=Math.min(t,span,k?y/k:2), r=Math.min(2-t,span,k?(max-y)/k:2)
        line(t-l,y-k*l,t+r,y+k*r,b,2)
      }
      return {X,Y,points,curve,line,tangent}
    }
    return {w,h,c,a,b,ink,gray,axis,grid,paper,stroke,shade,label,dot,axes}
  }

  function race({w,h,c,a,b,grid,gray,axis,stroke,label}) {
    const t=val('race-time'), size=Math.min(1.1,w/414), X=s=>55*size+8+s*(w-80*size-14)/5
    const lanes=[h*.39,h*.84]
    for(let i=0;i<=5;i++) {
      for(const y of lanes)stroke([[X(i),y-h*.22],[X(i),y+5]],grid,1,[3,4])
      label(X(i),h-14,i===5?'5 米':i)
    }
    lanes.forEach((y,car)=>{
      const color=car?b:a, s=distance(car,t), x=X(s)
      stroke([[6,y],[w-6,y]],axis)
      stroke([[X(0),y],[x,y]],color,2.6)
      // A front axle is the tracked point. Wheel spokes rotate with distance.
      c.save()
      c.translate(x,y)
      c.scale(size,size)
      c.fillStyle=color
      c.beginPath()
      c.moveTo(-50,-9)
      c.lineTo(-48,-21)
      c.lineTo(-40,-23)
      c.quadraticCurveTo(-35,-34,-26,-34)
      c.lineTo(-16,-34)
      c.quadraticCurveTo(-10,-34,-3,-23)
      c.quadraticCurveTo(12,-22,13,-14)
      c.lineTo(13,-8)
      c.lineTo(-49,-8)
      c.fill()
      c.fillStyle=getComputedStyle(story).getPropertyValue('--sheet')
      c.beginPath()
      c.moveTo(-36,-23);c.lineTo(-30,-31);c.lineTo(-23,-31);c.lineTo(-23,-23)
      c.closePath();c.fill()
      c.beginPath()
      c.moveTo(-20,-31);c.lineTo(-14,-31);c.lineTo(-7,-23);c.lineTo(-20,-23)
      c.closePath();c.fill()
      c.fillRect(7,-18,5,3)
      c.fillRect(-20,-20,5,1.5)
      for(const dx of [-36,0]){
        c.save()
        c.translate(dx,-7)
        c.rotate(s*8)
        c.beginPath();c.arc(0,0,7,0,7)
        c.fillStyle='#34403d';c.fill()
        c.strokeStyle='#f9f6ed';c.lineWidth=1.6;c.stroke()
        stroke([[-3,0],[3,0]],'#f9f6ed',1.6)
        stroke([[0,-3],[0,3]],'#f9f6ed',1.6)
        c.restore()
      }
      c.restore()
      stroke([[x,y],[x,y+6]],color,2)
      byId(car?'pos-b':'pos-a').textContent=s.toFixed(2)+' 米'
      byId(car?'speed-b':'speed-a').textContent=speed(car,t).toFixed(2)+' 米/秒'
    })
    for(const button of stops)button.setAttribute('aria-pressed',String(+button.dataset.at===t))
    const delta=distance(1,t)-distance(0,t)
    const note=!t?'两车并排出发，前轮对齐零刻度。':t===2?'两车速度相同，乙车多走了 1 米。':t===1?'两车速度相同，乙车领先 0.5 米。':'乙车领先 '+(delta<.001?'不到 0.001':fmt(delta))+' 米。'
    byId('race-result').textContent=note
    byId('race').setAttribute('aria-label',fmt(t)+' 秒，'+note)
    setOutput('race-time',t.toFixed(3)+' 秒')
  }

  function trace({axes,a,b,shade,dot}, figure) {
    const gap=figure.querySelector('[aria-pressed=true]').dataset.view==='gap'
    const {X,Y,line,curve}=axes(gap?'乙车速度 − 甲车速度（米/秒）':'速度（米/秒）',gap?1:4)
    const t=val('trace-time'), va=speed(0,t), vb=speed(1,t)
    // Each half-second is linear. Fill only the distance gained so far.
    for(let start=0;start<t;start+=.5){
      const end=Math.min(t,start+.5)
      const lower=u=>[X(u),Y(gap?0:speed(0,u))]
      const upper=u=>[X(u),Y(speed(1,u)-(gap?speed(0,u):0))]
      shade([lower(start),upper(start),upper(end),lower(end)],b,.23)
    }
    if(!gap) curve(t=>speed(0,t),a)
    curve(t=>speed(1,t)-(gap?speed(0,t):0),b,2.5,gap?[]:[7,4])
    for(const t of [0,1,2])dot(X(t),Y(gap?0:2*t),gap?b:a)
    const delta=distance(1,t)-distance(0,t)
    line(t,0,t,gap?1:4,b,1.3,[3,3])
    if(!gap)dot(X(t),Y(va),a)
    dot(X(t),Y(gap?vb-va:vb),b)
    setOutput('trace-time',fmt(t)+' 秒')
    values('gap-values','速度差 '+fmt(vb-va)+' 米/秒','车距 '+fmt(delta,4)+' 米')
    byId('trace').setAttribute('aria-label',gap?'乙车与甲车的速度差随时间的变化':'两车速度随时间的变化')
    byId('trace-note').textContent=gap?'阴影面积就是乙车领先的距离。只要速度差仍为正，车距就还在增大。':'实线表示甲车的速度，虚线表示乙车的速度。两线之间的阴影面积就是此时的车距。'
  }

  function bounds({axes,a,b,shade},figure,car) {
    const n=val('parts'), dt=2/n
    const {X,Y,line,curve}=axes('速度（米/秒）',4)
    let lo=0, hi=0
    for(let i=0;i<n;i++) {
      const t=i*dt, u=(i+1)*dt, low=speed(car,t), high=speed(car,u)
      lo+=low*dt
      hi+=high*dt
      for(const [y,z,col,alpha] of [[0,low,a,.14],[low,high,b,.35]]){
        shade([[X(t),Y(y)],[X(t),Y(z)],[X(u),Y(z)],[X(u),Y(y)]],col,alpha)
        line(t,y,t,z,col,.7)
        line(t,z,u,z,col,1)
      }
    }
    curve(t=>speed(car,t),a)
    setOutput('parts',n+' 段')
    values('bound-values','低估 '+fmt(lo)+' 米','高估 '+fmt(hi)+' 米')
    byId('bound-note').textContent='两者相差 '+fmt(hi-lo)+' 米。'
  }

  function zoom({axes,a,b,axis,dot}) {
    const u=val('step-time'), t=1+u
    const {X,Y,line,curve}=axes('位置（米）',4)
    curve(x=>x*x,axis,2)
    line(.5,0,2,3,a,2)
    if(u){
      line(1,1,t,t*t,b,1.8,[5,4])
      line(t,0,t,t*t,b,1,[3,4])
      dot(X(t),Y(t*t),b)
    }
    dot(X(1),Y(1),a)
    values('slope-values','切线斜率 2',u?'割线斜率 '+fmt(2+u):'两点重合')
    setOutput('step-time',fmt(u)+' 秒')
    byId('zoom-note').textContent=u?'绿色切线给出的估计与实际位移相差 '+fmt(u*u,4)+' 米。':'此时差商没有定义，瞬时速度由极限给出。'
  }

  function coupled({axes,a,b,h,dot,shade},figure,car) {
    const t=val('until'), s=distance(car,t), v=speed(car,t)
    const pos=axes('位置（米）',5,0,h/2), vel=axes('速度（米/秒）',4,h/2,h)
    const fn=x=>speed(car,x)
    pos.curve(x=>distance(car,x),a)
    pos.tangent(t,s,v)
    const corners=[0,.5,1,1.5].filter(x=>x<t).concat(t)
    shade([...corners.map(x=>[vel.X(x),vel.Y(fn(x))]),[vel.X(t),vel.Y(0)]],a,.2)
    vel.curve(fn,a)
    for(const [plot,y] of [[pos,s],[vel,v]]) {
      plot.line(t,0,t,y,b,1.6)
      plot.line(0,y,t,y,b,1,[3,4])
      dot(plot.X(t),plot.Y(y),b)
    }
    values('pair-values','位移 '+fmt(s)+' 米','速度 '+fmt(v)+' 米/秒')
    setOutput('until',fmt(t)+' 秒')
    byId('pair-note').textContent='下图阴影面积对应 '+fmt(s)+' 米的位移。'
  }

  function shift({axes,a,b,axis,dot}) {
    const start=val('initial'), end=start+4
    const {X,Y,line,curve}=axes('位置（米）',14,0,undefined,2)
    curve(t=>t*t,axis,2,[6,4])
    curve(t=>start+t*t,a)
    line(0,start,2,start,b,1,[3,4])
    line(2,start,2,end,b,2)
    dot(X(0),Y(start),a)
    dot(X(2),Y(end),b)
    values('initial-values','起点 '+start+' 米','终点 '+end+' 米')
    setOutput('initial',start+' 米')
  }

  function middle({axes,a,b,axis,dot,label,shade},figure,car) {
    const mean=distance(car,2)/2, xi=car?9/8:1
    const {X,Y,line,curve}=axes('速度（米/秒）',4)
    // The deficit before the crossing exactly balances the surplus after it.
    const knots=[0,.5,1,xi,1.5,2]
    for(const side of [knots.slice(0,4),knots.slice(3)]){
      shade([[X(side[0]),Y(mean)],...side.map(t=>[X(t),Y(speed(car,t))]),[X(side.at(-1)),Y(mean)]],side[0]===0?b:a,.16)
    }
    curve(t=>speed(car,t),a)
    line(1,0,1,2,axis,1.4,[3,3])
    dot(X(1),Y(2),a)
    line(0,mean,2,mean,b,1.6,[6,4])
    line(xi,0,xi,mean,b,1.4,[3,3])
    dot(X(xi),Y(mean),b)
    label(X(0)+7,Y(mean)-13,'平均速度 '+mean,b,'left')
    byId('middle-note').textContent=car?'按平均速度行驶，走过的总路程不变。虚线上方多出的面积，正好补足下方缺少的面积。':'甲车在第 1 秒末达到平均速度。水平线上下的两个三角形面积相等。'
  }

  const plots={race,trace,bounds,zoom,coupled,'origin-shift':shift,middle}
  function refresh(el) {
    if (!el.clientWidth) return
    const figure=el.closest('figure')
    const car=Number(figure.querySelector('[data-car][aria-pressed=true]')?.dataset.car || 0)
    plots[el.id](surface(el),figure,car)
  }
  const observer=new ResizeObserver(entries=>entries.forEach(entry=>refresh(entry.target)))
  const charts=Object.keys(plots).map(byId)
  for(const el of charts) {
    const figure=el.closest('figure')
    const choice=figure.querySelectorAll('.story-choice button')
    for(const button of choice)button.onclick=()=>{
      for(const option of choice)option.setAttribute('aria-pressed',String(option===button))
      refresh(el)
    }
    const input=figure.querySelector('input')
    if(input)input.oninput=()=>refresh(el)
    observer.observe(el)
  }
  byId('theme').addEventListener('click',()=>charts.forEach(refresh))

  const time=byId('race-time'), play=byId('race-play')
  const stops=story.querySelectorAll('[data-at]')
  for(const button of stops)button.onclick=()=>{
    time.value=button.dataset.at
    pause()
    refresh(byId('race'))
  }
  let frame=null
  function syncPlay(){
    const mode=frame!==null?1:+time.value===2?2:0
    const caption=[+time.value?'继续':'播放','暂停','重播'][mode]
    play.replaceChildren(byId('race-icons').content.children[mode].cloneNode(true),caption)
    play.title=caption+'行程'
    play.setAttribute('aria-label',caption)
  }
  function pause(){
    cancelAnimationFrame(frame)
    frame=null
    syncPlay()
  }
  play.onclick=()=>{
    if(frame!==null)return pause()
    if(+time.value===2)time.value=0
    const start=performance.now()-time.value*3000
    function tick(now) {
      time.value=Math.max(0,Math.min(2,(now-start)/3000))
      refresh(byId('race'))
      if(+time.value>=2||story.hidden)return pause()
      frame=requestAnimationFrame(tick)
    }
    frame=requestAnimationFrame(tick)
    syncPlay()
  }
  time.addEventListener('input',pause)
  byId('race-reset').onclick=()=>{
    time.value=0
    pause()
    refresh(byId('race'))
  }
  document.addEventListener('visibilitychange',()=>{if(document.hidden)pause()})
  window.addEventListener('hashchange',()=>{if(story.hidden)pause()})
})()
