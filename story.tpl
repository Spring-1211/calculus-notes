<article id="story" hidden aria-labelledby="story-title">
  <section class="scene opening">
    <div>
      <h1 id="story-title">三次测速</h1>
      <p>两辆车并排起步，沿直路向前开。每隔一秒测一次速度，三次读数，两车次次相同。</p>
      <table aria-label="两车测速记录，速度单位为米每秒">
        <thead><tr><th>时刻</th><th><button data-at="0" title="查看起点">0 秒</button></th><th><button data-at="1" title="查看第 1 秒末">1 秒</button></th><th><button data-at="2" title="查看第 2 秒末">2 秒</button></th></tr></thead>
        <tbody>
          <tr><th class="car-a">甲车</th><td>0</td><td>2</td><td>4</td></tr>
          <tr><th class="car-b">乙车</th><td>0</td><td>2</td><td>4</td></tr>
        </tbody>
        <caption>速度单位为米／秒</caption>
      </table>
      <p class="question">两秒后，它们还并排吗？</p>
    </div>
    <figure>
      <div class="race-track">
        <canvas id="race" role="img" aria-label="两辆车从同一位置出发，前轮对应行驶距离"></canvas>
        <div class="car-a">甲车 <b id="speed-a"></b><span id="pos-a"></span></div>
        <div class="car-b">乙车 <b id="speed-b"></b><span id="pos-b"></span></div>
      </div>
      <div class="transport">
        <button id="race-play" title="慢放两秒行程" aria-label="播放">@play@播放</button>
        <label><input id="race-time" type="range" min="0" max="2" step="0.005" value="0" aria-label="行驶时间（秒）"><output for="race-time"></output></label>
        <button id="race-reset" title="回到起点" aria-label="回到起点">@skip-back@</button>
      </div>
      <figcaption id="race-result"></figcaption>
      <template id="race-icons">@play@@pause@@rotate-ccw@</template>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>乙车怎么多走了一米？</h2>
      <p>只凭三次读数，无法判断两车是否并排。经过同样的三个点，可以画出不同的速度曲线。</p>
      <p>看第一秒。甲车用一整秒匀加速到 2&nbsp;米/秒。乙车只用半秒就匀加速到同样的速度，接着匀速开了半秒。</p>
      <p>后半秒，甲车渐渐追上了乙车的速度。可只要乙车还快一点，两车之间的距离就还在拉大。</p>
      <p>乙车比甲车快多少？速度差从 0 均匀增到 1&nbsp;米/秒，又均匀降回 0。平均下来，乙车快了 0.5&nbsp;米/秒，一秒就多走了半米。这正是图中一个三角形的面积。</p>
      <p>第二秒，速度差重复了同样的变化。<strong>两次各多走半米，合起来就是一米。</strong></p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="比较速度">
        <button data-view="speed" aria-pressed="true">两车速度</button>
        <button data-view="gap" aria-pressed="false">速度差</button>
      </div>
      <canvas id="trace" role="img" aria-label="两车速度随时间的变化"></canvas>
      <figcaption id="trace-note"></figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>多测几次，能有多准？</h2>
      <p>回到那张表。如果还知道两车都没有减过速，能把各自走过的距离限定在多小的范围里？</p>
      <p>第一秒，车速最高为 2&nbsp;米/秒，最多走 2 米。第二秒，车速介于 2 和 4&nbsp;米/秒之间，至少走 2 米，至多走 4 米。合起来，两秒走了 2 到 6 米。</p>
      <p>现在把两秒等分成 $n$ 段。每段用起始速度乘以时长，得到一个低估值。换成末尾的速度，就得到一个高估值。</p>
      <p>把各段的高估值加起来，再减去所有低估值。每个中间读数既是上一段的末速，又是下一段的初速，正好抵消。两种估计相差</p>
      $ \frac{2}{n}\bigl[v(2)-v(0)\bigr]=\frac{8}{n}\ \mathrm{m}.$
      <p><strong>每段时长减半，估计范围也缩小一半。</strong>对同一辆车，上下界逐渐趋向同一个数，这就是速度对时间的定积分。甲车走了 4 米，乙车走了 5 米。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="选择估计位移的车辆">
        <button data-car="0" aria-pressed="true">甲车</button><button data-car="1" aria-pressed="false">乙车</button>
      </div>
      <div id="bound-values" class="story-values"></div>
      <canvas id="bounds" role="img" aria-label="低估与高估之间的矩形面积"></canvas>
      <label>等分段数<input type="range" id="parts" min="2" max="64" step="2" value="2"><output for="parts"></output></label>
      <figcaption>绿色部分是低估值，再加上橙色部分就是高估值。<span id="bound-note"></span></figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>只知道位置，怎么测速？</h2>
      <p>这次收起速度表，只用相机记录位置。出发 $t$ 秒后，甲车走了 $s(t)=t^2$ 米。第 1 秒末，它有多快？</p>
      <p>这一刻之前的 0.1 秒，平均速度是 1.9&nbsp;米/秒。之后的 0.1 秒，平均速度是 2.1&nbsp;米/秒。</p>
      <p>把另一个时刻写成 $1+\Delta t$。只要 $\Delta t\ne0$，这两个时刻之间的平均速度就是</p>
      $ \frac{s(1+\Delta t)-s(1)}{\Delta t}=2+\Delta t.$
      <p>无论从哪一侧靠近，平均速度都趋向 2&nbsp;米/秒。这个极限就是甲车的瞬时速度，也是位置函数在这一刻的导数 $s'(1)$。</p>
      <p>把等式两边乘以 $\Delta t$，就能看出，用这一刻的速度估计位移，误差有多大。</p>
      $ \Delta s=\underbrace{2\Delta t}_{\mathrm ds}+(\Delta t)^2.$
      <p>第一项是沿切线算出的位移，叫作微分。第二项是误差。时间间隔缩到十分之一，误差就缩到百分之一。</p>
    </div>
    <figure>
      <div class="story-values" id="slope-values"></div>
      <canvas id="zoom" role="img" aria-label="甲车位置曲线上的割线逼近切线"></canvas>
      <label>时间增量<input type="range" id="step-time" min="-1" max="1" step="0.01" value="0.75"><output for="step-time"></output></label>
      <figcaption id="zoom-note"></figcaption>
    </figure>
  </section>

  <section class="scene" id="story-limits">
    <div>
      <h2>两种极限，哪里不同？</h2>
      <p>车沿直线行驶，位置是时间的函数。已知位置，怎样求出某一刻的速度？反过来，已知每一刻的速度，怎样求出一段时间内的位移？</p>
      <p>求瞬时速度，固定一个时刻，让计算平均速度的时间间隔趋于零。</p>
      <p>求位移，保留整段时间，把它分得越来越细，让最长一段的时长趋于零。</p>
    </div>
    <figure>
    <div class="ov-pair">
     <a href="#formula2"><h3>微分学</h3><p>从位置求速度</p>
      <canvas data-ov="local" role="img" aria-label="切线斜率表示这一点的变化率"></canvas>
      <span>位置图上切线的斜率</span></a>
     <a href="#formula4"><h3>积分学</h3><p>从速度求位移</p>
      <canvas data-ov="sum" role="img" aria-label="图中阴影的面积表示累积量"></canvas>
      <span>速度图下的有向面积</span></a>
    </div>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>同一段路，两种算法</h2>
      <p>甲车从 0 米开到 4 米，位移是 4 米。速度图下的三角形，底为 2 秒，高为 4&nbsp;米/秒，面积也给出 4 米。换成乙车的折线，两种算法为什么仍然一致？</p>
      <p>把行程分成小段。每段的位移等于平均速度乘以时长。根据拉格朗日中值定理，在这一段里，总有某一刻 $\xi_i$ 的瞬时速度恰好等于平均速度。</p>
      $ s(t_i)-s(t_{i-1})=v(\xi_i)\,\Delta t_i.$
      <p>从时刻 $a$ 加到时刻 $b$。左边，上一段的终点就是下一段的起点，中间各项依次抵消。右边，每一项都是一个小矩形的面积，加起来就是黎曼和。</p>
      <p>两车的速度都连续。当最长一段的时长趋于零，黎曼和就趋于定积分。</p>
      <div class="story-key">$ s(b)-s(a)=\int_a^b v(t)\,\mathrm dt.$</div>
      <p><strong>位置图上的高度差，等于速度图下的有向面积。</strong></p>
      <p>把位置换成任意在 $[a,b]$ 上连续可导的函数 $F$，同样的推导给出<a href="#formula5">微积分基本定理</a>中的牛顿–莱布尼茨公式。</p>
      $ \int_a^b F'(x)\,\mathrm dx=F(b)-F(a).$
      <p>把变化率沿区间累积，得到的就是终值减去初值。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="比较位置与速度">
        <button data-car="0" aria-pressed="true">甲车</button><button data-car="1" aria-pressed="false">乙车</button>
      </div>
      <div class="story-values" id="pair-values"></div>
      <canvas id="coupled" role="img" aria-label="同一时刻的位置和速度，切线斜率等于速度，位置变化等于阴影面积"></canvas>
      <label>终点时刻<input type="range" id="until" min="0" max="2" step="0.005" value="2"><output for="until"></output></label>
      <figcaption>上图切线的斜率，正是下图同一时刻的速度。<span id="pair-note"></span></figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>速度表还漏掉了什么？</h2>
      <p>甲车两秒走了 4 米。它可以从 0 米开到 4 米，也可以从 4 米开到 8 米。两次行程的速度记录完全一样。</p>
      <p>把从出发到时刻 $t$ 的位移记作 $\Phi(t)$。</p>
      $ \Phi(t)=\int_0^t v(u)\,\mathrm du.$
      <p>再过一小段时间，速度图下多出一条窄带。用新增的面积除以这段时间，得到平均速度。由于速度连续，当这段时间趋于零时，平均速度就趋于这一刻的速度。</p>
      <p>因此，在区间内部有 $\Phi'(t)=v(t)$。位置 $s(t)$ 和位移 $\Phi(t)$ 的导数相同，由中值定理，两者只差一个常数。</p>
      <div class="story-key">$ s(t)=\Phi(t)+C,\qquad C=s(0).$</div>
      <p>出发时，位移为零。<strong>原函数里的常数 $C$，正是速度表没有记下的起点。</strong></p>
    </div>
    <figure>
      <div class="story-values" id="initial-values"></div>
      <canvas id="origin-shift" role="img" aria-label="平移甲车的位置曲线，位移与速度保持不变"></canvas>
      <label>甲车起点<input id="initial" type="range" min="0" max="10" step="1" value="4"><output for="initial"></output></label>
      <figcaption>虚线是从零出发的甲车。起点改变，甲车两秒内的位移始终是 4 米。</figcaption>
    </figure>
  </section>

  <section class="scene" id="ov-core">
    <div>
      <h2>一个具体的例子</h2>
      <p>让甲车按原来的规律 $s(t)=t^2$ 继续开到第 3 秒末。从第 1 秒末到第 3 秒末，它从 1 米处开到 9 米处，位移是 8 米。</p>
      <p>只看速度 $v(t)=2t$，也能算出这 8 米。每小段用起始速度乘以时长，得到一个矩形的面积。分得越细，矩形的总面积越接近梯形的面积。</p>
      <div class="story-key">$ s(3)-s(1)=\int_1^3 2t\,\mathrm dt=8.$</div>
      <p>若把终点改为时刻 $b$，只要知道第 1 秒末的位置，就能求出终点的位置。</p>
      $ s(b)=s(1)+\int_1^b v(t)\,\mathrm dt.$
      <p>再把 8 米除以 2 秒，得到平均速度 4&nbsp;米/秒。它既是位置图上弦的斜率，也是速度图上梯形的平均高度。</p>
    </div>
    <figure class="ov-lab">
     <div class="ov-modes" role="group" aria-label="比较两幅图">
      <button aria-pressed="true" type="button">位移</button><button aria-pressed="false" type="button">平均速度</button>
     </div>
     <div id="ov-values"></div>
     <canvas id="ov-motion" role="img" aria-label="位置和速度"></canvas>
     <label>终点时刻<input type="range" id="ov-end" min="1" max="3" step=".01" value="3"><output for="ov-end"></output></label>
     <label>等分段数<input type="range" id="ov-n" min="1" max="32" value="4"><output for="ov-n"></output></label>
     <figcaption id="ov-note"></figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>哪一刻恰好达到平均速度？</h2>
      <p>回到两车出发后的头两秒。甲车走了 4 米，平均速度是 2&nbsp;米/秒，恰好等于第 1 秒末的速度。乙车呢？</p>
      <p>乙车两秒走了 5 米，平均速度是 2.5&nbsp;米/秒。第 1 秒末，它的速度只有 2&nbsp;米/秒。接下来半秒，车速均匀增加了 2&nbsp;米/秒。增加 0.5&nbsp;米/秒只需这半秒的四分之一，所以乙车在 1.125 秒时达到平均速度。</p>
      <p>平均速度介于最低速度和最高速度之间。速度连续，就一定能取到这个平均值。用公式写出来，就是积分中值定理。</p>
      $ \frac{1}{b-a}\int_a^b v(t)\,\mathrm dt=v(\xi).$
      <p>定理保证这样的时刻 $\xi$ 一定在 $a$ 与 $b$ 之间。至于它是不是恰好在正中间，要看速度怎样变化。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="比较中点速度与平均速度">
        <button data-car="0" aria-pressed="false">甲车</button><button data-car="1" aria-pressed="true">乙车</button>
      </div>
      <canvas id="middle" role="img" aria-label="两秒内的平均速度和中点速度"></canvas>
      <figcaption id="middle-note"></figcaption>
    </figure>
  </section>

  <section class="story-ending">
    <h2>如果每次都在正中间呢？</h2>
    <p>在甲车的速度图上任取一段。过中点时刻对应的点画一条水平线，两边的三角形恰好一样大，一边多出的面积正好补上另一边少的面积。</p>
    <p>所以，只要速度图是一条直线，<strong>任取一段时间</strong>，平均速度都等于中点时刻的速度。反过来，若一条连续的速度曲线在每一段上都满足这个条件，它一定是直线吗？</p>
    <details>
      <summary>固定中点，让两端同时向外移动 @chevron-down@</summary>
      <p>固定中点 $x$，让左右端点各离它 $r$。若每个这样的区间都满足要求，就有</p>
      $ \int_{x-r}^{x+r}v(t)\,\mathrm dt=2r\,v(x).$
      <p>对 $r$ 求导。区间向两边伸长，左右各添一条窄带。</p>
      $ \frac{v(x-r)+v(x+r)}{2}=v(x).$
      <p>这正好说，连接曲线上任意两点，弦的中点还在曲线上。把弦对半分，再对半分，得到的点可以任意靠近弦上的每一个点。由连续性，整条弦都在曲线上。</p>
      <p>所以只有直线 $v(t)=kt+c$ 做得到，水平线也包括在内。</p>
      <p>故事开头，三个点之间可以有许多种连法。现在，多了一个关于每段平均值的条件，<strong>那条直线终于是唯一的了。</strong></p>
    </details>
    <a class="jump" href="#chapter8">再读微积分基本定理 @arrow-up-right@</a>
  </section>
</article>
