const assert = require('node:assert/strict')
const fs = require('node:fs')
const html = fs.readFileSync('dist/index.html','utf8')
const reference = fs.readFileSync('reference.tpl','utf8')
const ids = new Set([...html.matchAll(/\bid="([^"]+)"/g)].map(m=>m[1]))
for(const [,anchor] of html.matchAll(/href="#([^"]+)"/g)) {
  assert(ids.has(anchor), 'Missing section '+anchor)
}
const orders = [...reference.matchAll(/<td>\$o\(x\^(\d+)\)\$<\/td>/g)].map(m=>Number(m[1]))
assert.deepEqual(orders,[9,8,9,9,9,6,6,6,6,5])
const story = fs.readFileSync('story.tpl','utf8')
const plots = ['race','trace','bounds','zoom','coupled','origin-shift','middle']
assert.deepEqual([...story.matchAll(/<canvas id="([^"]+)"/g)].map(m=>m[1]),[...plots.slice(0,-1),'ov-motion','middle'])
assert(story.includes('id="ov-core"') && story.includes('id="story-limits"'))
const overview = fs.readFileSync('overview.tpl','utf8')
const map=overview.match(/<figure class="course-map"[^>]*>([\s\S]*?)<\/figure>/)[1]
assert(overview.indexOf(map)<overview.indexOf('class="ov-quote"'))
assert.equal((map.match(/class="map-side"/g)||[]).length,2)
assert.equal((map.match(/class="map-mark map-point"/g)||[]).length,2)
assert.equal((map.match(/<a href=|<a class="map-title" href=/g)||[]).length,15)
for(const topic of ['实数体系','映射、函数、数列','极限','连续','一元微分学','一元积分学','微积分基本定理'])assert(map.includes(topic))
assert.equal((overview.match(/<section\b/g)||[]).length,10)
assert(!/ov-core|ov-motion|求位移/.test(overview))
assert.deepEqual([...overview.matchAll(/<h2><i>(\d+)<\/i>/g)].map(m=>m[1]),['01','02','03','04','05','06','07','08','09','10'])
assert.deepEqual([...overview.matchAll(/href="#(ov-[^"]+)"[^>]*><i>/g)].map(m=>m[1]),[...overview.matchAll(/<section id="([^"]+)"/g)].map(m=>m[1]))
assert.equal((overview.match(/<canvas\b/g)||[]).length,16)
for(const target of ['chain-rule','substitution','by-parts']){
 assert(overview.includes('href="#'+target+'"'))
 assert(ids.has(target))
}
assert.equal((map.match(/class="map-mark map-point"[^>]*>x<\/text>/g)||[]).length,2)
assert.equal((story.match(/<canvas\b/g)||[]).length,10)
assert.equal((html.match(/<canvas\b/g)||[]).length,35+plots.length+19)
assert.deepEqual([...html.match(/<nav>(.*?)<\/nav>/s)[1].matchAll(/href="#(\w+)"/g)].map(m=>m[1]),['overview','formulas','ideas','reference','story'])
assert(html.includes('<option>观其大略</option>'))
assert(html.includes('<a href="#reference">常见公式</a><a href="#story">一个故事</a>'))
assert(html.includes('<option>一个故事</option>'))
assert(fs.readFileSync('.github/ISSUE_TEMPLATE/feedback.yml','utf8').includes('- 一个故事'))
for(const id of plots)assert(ids.has(id))
const {speed,distance}=require('./story.js')
assert(ids.has('trace-time') && ids.has('gap-values'))
for(const [t,gap,lead] of [[.5,1,.25],[.75,.5,.4375],[1,0,.5],[2,0,1]]){
  assert.equal(speed(1,t)-speed(0,t),gap)
  assert.equal(distance(1,t)-distance(0,t),lead)
}
for(const car of [0,1]){
  assert.deepEqual([0,1,2].map(t=>speed(car,t)),[0,2,4])
  assert.equal(distance(car,2),car?5:4)
  assert.equal(speed(car,car?1.125:1),distance(car,2)/2)
  // Velocity is linear between half seconds. Each trapezoid gives the exact displacement.
  for(let i=0;i<400;i++){
    const a=i/200,b=(i+1)/200
    const dx=(b-a)*(speed(car,a)+speed(car,b))/2
    assert(Math.abs(distance(car,b)-distance(car,a)-dx)<1e-12)
  }
}
assert.equal(distance(1,1.125),1.78125)
assert(!html.includes('/Users/') && !html.includes('/tmp/'))
assert(!html.includes('katex-error'))
assert(html.includes('template=feedback.yml'))
assert(html.includes('id="back-top" href="#top"'))
assert(html.includes("q('#feedback-open').onclick"))
assert(!html.includes("q('footer a').onclick"))
assert(html.includes('id="issue-link" href="https://github.com/Spring-1211/calculus-notes/issues/new?template=feedback.yml"'))
assert(html.includes('data:font/woff2;base64,'))
assert(ids.has('fullscreen') && ids.has('theme'))
assert(html.includes('fullscreenchange') && html.includes('requestFullscreen'))
