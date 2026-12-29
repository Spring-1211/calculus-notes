// Run after npm test with Playwright and Chrome available: node browser-check.cjs
const { chromium } = require('playwright')
const { pathToFileURL } = require('node:url')
const assert = require('node:assert/strict')

async function check(browser) {
  const page = await browser.newPage({reducedMotion:'reduce'})
  const errors = []
  page.on('pageerror', e => errors.push(e.message))
  const base = pathToFileURL(__dirname+'/index.html').href
  async function visit(id) {
    await page.goto(base+'#'+id)
    await page.locator('#'+id).waitFor({state:'visible'})
    await page.evaluate(async()=>{
      await document.fonts.ready
      await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
    })
  }
  for(const width of [320,375,414,800,900,1280]) {
    await page.setViewportSize({width,height:617})
    for(const id of ['overview','formulas','ideas','reference','story']) {
      await visit(id)
      const failures = await page.locator(id==='ideas'?'#lessons':'#'+id).evaluate(async root=>{
        root.querySelectorAll('details').forEach(d=>d.open=true)
        await new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve)))
        const issues = []
        if(document.documentElement.scrollWidth>innerWidth)issues.push('page width')
        for(const node of root.querySelectorAll('.katex-display,.tab,figure,.rule-eq,.readout,.relation')){
          if(node.clientWidth && node.scrollWidth>node.clientWidth+3)issues.push(node.textContent.slice(0,32))
        }
        for(const range of root.querySelectorAll('input[type=range]')){
          if(!range.clientWidth)continue
          const saved=range.value
          for(const value of [range.min,range.max,saved]){
            range.value=value
            range.dispatchEvent(new Event('input'))
            const output=range.closest('label').querySelector('output')
            if(!output?.textContent || /NaN|undefined/.test(output.textContent))issues.push('range '+range.id)
          }
        }
        for(const c of root.querySelectorAll('canvas')){
          if(!c.clientWidth || !c.getContext('2d').getImageData(0,0,c.width,c.height).data.some(Boolean))
            issues.push('empty chart '+(c.id||c.dataset.graph||c.dataset.ov))
        }
        return issues
      })
      assert.deepEqual(failures,[],id+' at '+width+'px: '+failures.join(', '))
    }
    for(const id of ['lhopital','cauchy','chain-rule','substitution','by-parts','monotone']){
      await visit(id)
      const offset=await page.locator('#'+id).evaluate(el=>el.getBoundingClientRect().top-
        Math.max(...['header','#mobilebar'].map(s=>document.querySelector(s).getBoundingClientRect().bottom)))
      assert(offset>=0 && offset<150, id+' at '+width+'px: '+offset)
    }
    console.log(width+'px passed')
  }
  await page.setViewportSize({width:414,height:617})
  await visit('ideas')
  await page.click('#menu')
  await page.click('#drawer [data-i="7"]')
  await page.waitForURL(url=>url.hash==='#chapter8')
  await page.waitForFunction(()=>document.querySelector('#mobilebar span').textContent.includes('08 / 08'))
  await page.evaluate(()=>Object.defineProperty(navigator,'clipboard',{
    value:{writeText:async()=>{throw Error('denied')}}
  }))
  await page.click('#feedback-open')
  await page.fill('#feedback-text','测试问题')
  await page.click('#feedback-copy button[type=submit]')
  const manual = page.locator('#feedback-manual')
  await manual.waitFor({state:'visible'})
  assert.equal(await manual.inputValue(),'一元微积分 · 基础知识\n测试问题')
  await page.fill('#feedback-text','修改后的问题')
  assert(await manual.isHidden())
  assert.deepEqual(errors,[])
}
;(async()=>{
  const browser = await chromium.launch({channel:'chrome'})
  try { await check(browser) } finally { await browser.close() }
})().catch(e=>{console.error(e);process.exitCode=1})
