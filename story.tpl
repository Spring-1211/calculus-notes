<article id="story" hidden aria-labelledby="story-title">
  <section class="scene opening">
    <div>
      <h1 id="story-title">三次测速</h1>
      <p>两辆车并排起步，沿直路向前开。每隔一秒，我们记下两辆车的速度。三次读数，次次相同。</p>
      <table aria-label="两车测速记录，速度单位为米每秒">
        <thead><tr><th>时刻</th><th>0 秒</th><th>1 秒</th><th>2 秒</th></tr></thead>
        <tbody>
          <tr><th class="car-a">甲车</th><td>0</td><td>2</td><td>4</td></tr>
          <tr><th class="car-b">乙车</th><td>0</td><td>2</td><td>4</td></tr>
        </tbody>
        <caption>速度单位为米／秒</caption>
      </table>
      <p class="question">两秒后，它们还并排吗？</p>
    </div>
    <figure>
      <div class="story-values">
        <span class="car-a">甲车 <b id="speed-a"></b></span>
        <span class="car-b">乙车 <b id="speed-b"></b></span>
      </div>
      <canvas id="race" role="img" aria-label="两辆车从同一位置出发，横轴是离起点的距离"></canvas>
      <div class="transport">
        <button id="race-play" title="慢放两秒行程" aria-label="慢放两秒行程">@play@</button>
        <label><input id="race-time" type="range" min="0" max="2" step="0.005" value="0" aria-label="行驶时间（秒）"><output for="race-time"></output></label>
        <button id="race-reset" title="回到起点" aria-label="回到起点">@rotate-ccw@</button>
      </div>
      <figcaption id="race-result"></figcaption>
      <template id="race-icons">@play@@pause@@rotate-ccw@</template>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>差距藏在哪里？</h2>
      <p>把三个测速点连成一条直线，你就画出了甲车。可谁说两次测速之间，速度一定沿着直线变呢？</p>
      <p>甲车一直匀加速。乙车每秒只用前半秒匀加速，就达到这一秒末的速度，后半秒匀速行驶。</p>
      <p>每一秒的前半秒结束时，乙车比甲车快 1 米／秒。再过半秒，甲车的速度又赶了上来。<strong>速度追平了，位置却没有。</strong></p>
      <p>速度差画出了两个三角形。每个三角形底为 1 秒，高为 1 米／秒。乙车每秒多走半米，两秒恰好多走一米。</p>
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
      <h2>再测几次，能有多准？</h2>
      <p>先忘掉两条连线。假如只知道两车都没减过速，第一秒内的速度就在 0 和 2 之间，第二秒在 2 和 4 之间。两秒内至少走了 2 米，至多走了 6 米。</p>
      <p>每段用起始速度乘以时长，得到位移的下界。换成终了速度，就得到上界。等分时间后，把两组矩形的面积相减，每个中间读数都出现两次，一加一减，正好抵消。</p>
      <p>两秒等分为 $n$ 段，每段长 $2/n$ 秒。上下估计之差为</p>
      $ \frac{2}{n}\bigl[v(2)-v(0)\bigr]=\frac{8}{n}.$
      <p><strong>还没算出答案，已经知道怎样把误差变小。</strong> 两辆车的估计范围一样宽，却分别收拢到 4 米和 5 米。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="选择估计位移的车辆">
        <button data-car="0" aria-pressed="true">甲车</button><button data-car="1" aria-pressed="false">乙车</button>
      </div>
      <div id="bound-values" class="story-values"></div>
      <canvas id="bounds" role="img" aria-label="低估与高估之间的矩形面积"></canvas>
      <label>等分段数<input type="range" id="parts" min="2" max="64" step="2" value="4"><output for="parts"></output></label>
      <figcaption>绿色部分是低估值，再加上橙色部分就是高估值。<span id="bound-note"></span></figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>一瞬间，怎么测速？</h2>
      <p>换一台只记录位置的相机。甲车在第 $t$ 秒的位置是 $s(t)=t^2$ 米。第一秒末，它有多快？</p>
      <p>从这一刻向前或向后看一小段时间。当 $\Delta t\ne0$ 时，平均速度为</p>
      $ \frac{s(1+\Delta t)-s(1)}{\Delta t}=2+\Delta t.$
      <p>向后看 0.1 秒是 1.9，向前看 0.1 秒是 2.1。当 $\Delta t\to0$，两边都趋向 2。这就是瞬时速度 $s'(1)$。</p>
      <p>把上式乘回 $\Delta t$，同一个等式又告诉我们，用当前速度估计位移，究竟差了多少。</p>
      $ \Delta s=\underbrace{2\Delta t}_{\mathrm ds}+(\Delta t)^2.$
    </div>
    <figure>
      <div class="story-values" id="slope-values"></div>
      <canvas id="zoom" role="img" aria-label="甲车位置曲线上的割线逼近切线"></canvas>
      <label>时间增量<input type="range" id="step-time" min="-1" max="1" step="0.01" value="0.75"><output for="step-time"></output></label>
      <figcaption><span id="zoom-note"></span>时间间隔缩到十分之一，切线近似的误差就缩到百分之一。</figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>同一段路，两种算法</h2>
      <p>把所有测速记录收起来。只要知道两个位置，相减就能算出位移。为什么速度图下的面积也能给出同一个答案？</p>
      <p>把旅程切成小段。每一段的位移都等于平均速度乘以时长。由拉格朗日中值定理，这个平均速度恰好是段内某一刻的速度。</p>
      $ s(t_i)-s(t_{i-1})=v(\xi_i)\,\Delta t_i.$
      <p>左边相加，中间的位置全消去。右边相加，恰好是一个黎曼和。两车的速度都连续，让最长一段的时长趋于零，就有</p>
      <div class="story-key">$ s(b)-s(a)=\int_a^b v(t)\,\mathrm dt.$</div>
      <p>在位置图上是两个高度之差，在速度图上是一片面积。这就是牛顿–莱布尼茨公式。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="比较位置与速度">
        <button data-car="0" aria-pressed="true">甲车</button><button data-car="1" aria-pressed="false">乙车</button>
      </div>
      <div class="story-values" id="pair-values"></div>
      <canvas id="coupled" role="img" aria-label="同一时刻的位置和速度，切线斜率等于速度，位置变化等于阴影面积"></canvas>
      <label>终点时刻<input type="range" id="until" min="0" max="2" step="0.005" value="1.5"><output for="until"></output></label>
      <figcaption>上图切线的斜率，正是下图同一时刻的速度。<span id="pair-note"></span></figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>速度表不知道的事</h2>
      <p>如果手里只有连续的速度记录，能还原位置吗？让终点时刻 $t$ 移动起来，记</p>
      $ \Phi(t)=\int_0^t v(u)\,\mathrm du.$
      <p>终点移动一点，旧的面积相减抵消，只剩一条窄带。它的面积除以宽度就是这段的平均速度。时间间隔趋于零时，在内点就得到 $\Phi'(t)=v(t)$。</p>
      <p>把整条位置曲线抬高十米，每一处的斜率都没变。同一份速度记录，可以对应无数个出发位置。</p>
      <div class="story-key">$ s(t)=\Phi(t)+C,\qquad C=s(0).$</div>
      <p>两个原函数的差，导数处处为零。由中值定理，它在同一区间上只能是常数。<strong>那个 $+C$，正是速度表没能记下的起点。</strong></p>
    </div>
    <figure>
      <div class="story-values" id="initial-values"></div>
      <canvas id="origin-shift" role="img" aria-label="平移甲车的位置曲线，位移与速度保持不变"></canvas>
      <label>甲车起点<input id="initial" type="range" min="0" max="10" step="1" value="4"><output for="initial"></output></label>
      <figcaption>虚线是从零出发的甲车。起点改变，甲车两秒内的位移始终是 4 米。</figcaption>
    </figure>
  </section>

  <section class="scene">
    <div>
      <h2>一定在正中间吗？</h2>
      <p>甲车两秒走了 4 米。平均速度是 2 米／秒，刚好就是第一秒末的速度。这是巧合吗？</p>
      <p>再看乙车。它在第一秒末的速度也是 2 米／秒，平均速度却是 2.5 米／秒。再过 $\tfrac18$ 秒，它才达到平均速度。</p>
      <p>平均高度不会超出曲线的最低点和最高点。速度连续，就一定能取到中间的每一个值。</p>
      $ \frac{1}{b-a}\int_a^b v(t)\,\mathrm dt=v(\xi).$
      <p>积分中值定理保证有<strong>某一刻</strong>，却没有指定是哪一刻。</p>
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
    <h2>把问题留给你</h2>
    <p>如果坚持要在正中间呢？什么样的连续速度函数，在<strong>任意一段时间</strong>内，平均速度都恰好等于中点的速度？</p>
    <p>画一条斜直线。中点两侧，一边多出的三角形恰好补上另一边少掉的三角形。可一条弯曲的线，也能在每一段都做到吗？</p>
    <details>
      <summary>让两个端点一起移动 @chevron-down@</summary>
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
