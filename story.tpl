<article id="story" hidden aria-labelledby="story-title">
  <section class="scene opening">
    <div>
      <h1 id="story-title">三次测速</h1>
      <p>两辆车并排起步。测速仪每秒记录一次，三次记录里，两辆车都一样快。</p>
      <table aria-label="两车测速记录，速度单位为米每秒">
        <thead><tr><th>米/秒</th><th><button data-at="0" title="查看起点">0 秒</button></th><th><button data-at="1" title="查看第 1 秒末">1 秒</button></th><th><button data-at="2" title="查看第 2 秒末">2 秒</button></th></tr></thead>
        <tbody>
          <tr><th class="car-a">甲车</th><td>0</td><td>2</td><td>4</td></tr>
          <tr><th class="car-b">乙车</th><td>0</td><td>2</td><td>4</td></tr>
        </tbody>
      </table>
      <p class="question">两秒后，两辆车还并排吗？</p>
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

  <section class="scene" id="story-gap">
    <div>
      <h2>速度差小了，车距也小了吗？</h2>
      <p>三次测速之间，发生了什么？第一秒，甲车用一整秒从静止匀加速到 2&nbsp;米/秒。乙车只用半秒就匀加速到同样的速度，随后保持匀速。</p>
      <p>半秒时，乙车已经领先了四分之一米。接下来，甲车越来越快，乙车却没有再加速。猜猜看，距离会缩短吗？</p>
      <p><strong>速度差在缩小，距离还在拉大。</strong>只要乙车还比甲车快，哪怕只快一点，也会继续拉大车距。到第一秒末，甲车才和乙车一样快。此时两车已相距半米。</p>
      <p>把乙车比甲车快的部分单独画出来。第一秒内，速度差先从 0 增到 1&nbsp;米/秒，再回到 0。速度差的图线和横轴围成了一个三角形。底是 1 秒，高是 1&nbsp;米/秒，面积正好是半米。第二秒，乙车又用同样的方式多走了半米。</p>
      <p class="story-key">这样开，乙车就多走了一米。要是两车始终并排，测速仪也会留下同样的三次记录。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="比较速度">
        <button data-view="speed" aria-pressed="true">两车速度</button>
        <button data-view="gap" aria-pressed="false">速度差</button>
      </div>
      <div class="story-values" id="gap-values"></div>
      <canvas id="trace" role="img" aria-label="两车速度随时间的变化"></canvas>
      <label>时刻<input id="trace-time" type="range" min="0" max="2" step="0.01" value="0.5"><output for="trace-time"></output></label>
      <figcaption id="trace-note"></figcaption>
    </figure>
  </section>

  <section class="scene" id="story-bounds">
    <div>
      <h2>多测几次，能有多准？</h2>
      <p>现在把两次测速之间的连线擦掉。只留下开头那张表，再告诉你两辆车都没减过速。凭这些，能知道它们走了多远吗？</p>
      <p>第一秒，车速在 0 到 2&nbsp;米/秒之间，最多走 2 米。第二秒，至少走 2 米，至多走 4 米。合在一起，每辆车都走了 2 到 6 米。</p>
      <p>改成每半秒测一次，甲车的范围缩到 3 至 5 米，乙车缩到 4 至 6 米。<strong>每把间隔缩短一半，上下界的差也跟着减半。</strong></p>
      <details>
       <summary>为什么恰好减半？ @chevron-down@</summary>
       <p>把两秒等分成 $n$ 段，每段长 $2/n$ 秒。车速不减，所以用每段的初速度乘以时长得到下界，换成末速度就得到上界。</p>
       <p>两组估计分别求和，再相减。上一段的末速度就是下一段的初速度，中间的读数全部抵消，只剩首尾两项。</p>
       $ \frac{2}{n}\bigl[v(2)-v(0)\bigr]=\frac{8}{n}\,\mathrm m $
       <p>分段数翻倍，这个差就减半。</p>
      </details>
      <p>随着间隔趋于零，每辆车的上下界趋向同一个数。对甲车是 4 米，对乙车是 5 米。这个极限就是速度对时间的<strong>定积分</strong>。</p>
    </div>
    <figure>
      <div class="story-choice" role="group" aria-label="选择估计位移的车辆">
        <button data-car="0" aria-pressed="true">甲车</button><button data-car="1" aria-pressed="false">乙车</button>
      </div>
      <div id="bound-values" class="story-values"></div>
      <canvas id="bounds" role="img" aria-label="低估与高估之间的矩形面积"></canvas>
      <label>等分段数<input type="range" id="parts" min="2" max="64" step="2" value="2"><output for="parts"></output></label>
      <figcaption>绿色面积给出下界，加上橙色面积就是上界。<span id="bound-note"></span></figcaption>
    </figure>
  </section>

  <section class="scene" id="story-speed">
    <div>
      <h2>一张照片能看出车速吗？</h2>
      <p>把测速仪换成一台相机。第一秒末，相机拍到甲车刚好经过 1 米处。单凭这个位置，能知道它此刻开得多快吗？</p>
      <p>一张照片只告诉我们车在哪里。再取一张，就能算出两张照片之间的平均速度。</p>
      <p>甲车的位置随时间按 $s(t)=t^2$ 变化。取早 0.1 秒的照片，算得 1.9&nbsp;米/秒。取晚 0.1 秒的照片，算得 2.1&nbsp;米/秒。若第二张照片拍于 $1+\Delta t$ 秒，且 $\Delta t\ne0$，平均速度为</p>
      $ \frac{s(1+\Delta t)-s(1)}{\Delta t}=2+\Delta t. $
      <p>让第二个拍摄时刻从任一侧靠近第一个，割线趋近切线，平均速度趋于 2&nbsp;米/秒。这就是第一秒末的瞬时速度，也是位置函数在这一刻的<strong>导数</strong>。</p>
      <details>
       <summary>按这一刻的速度估算，会差多少？ @chevron-down@</summary>
       <p>再过 0.1 秒，照当前速度估计，甲车会走 0.2 米。实际走了 0.21 米。多出的 1 厘米从哪里来？</p>
       $ \Delta s=\underbrace{2\,\Delta t}_{\mathrm ds}+(\Delta t)^2 $
       <p>沿切线算出的增量 $2\,\Delta t$ 就是微分。甲车还在加速，多走了 $(\Delta t)^2$ 米。时间间隔缩到十分之一，误差就缩到百分之一。</p>
      </details>
    </div>
    <figure>
      <div class="story-values" id="slope-values"></div>
      <canvas id="zoom" role="img" aria-label="甲车位置曲线上的割线逼近切线"></canvas>
      <label>时间增量<input type="range" id="step-time" min="-1" max="1" step="0.01" value="0.1"><output for="step-time"></output></label>
      <figcaption id="zoom-note"></figcaption>
    </figure>
  </section>

  <section class="scene" id="story-limits">
    <div>
      <h2>同样是把时间分细</h2>
      <p>刚才两次都让时间间隔趋于零。一次算出了两秒的路程，一次算出了某一刻的速度。区别在哪里？</p>
      <p>求速度，固定一个时刻，只看它旁边越来越短的一段，算这段路走得有多快。</p>
      <p>求位移，始终保留整段行程，把每一小段的位置变化都加起来。</p>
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

  <section class="scene" id="story-total">
    <div>
      <h2>那一米，究竟在哪里？</h2>
      <p>回到起点。甲车两秒走了 4 米，乙车走了 5 米。两车的终点相差一米，恰好等于速度图上两个小三角形的面积之和。</p>
      <p>只要速度连续，不论车怎样加速、减速，始终有</p>
      <div class="story-key">$ s(b)-s(a)=\int_a^b v(t)\,\mathrm dt. $</div>
      <p>左边用两个位置相减，右边把每一小段的位移相加。它们算的是同一个量。这就是<a href="#formula5">微积分基本定理</a>在这段路上的含义。</p>
      <details>
       <summary>为什么两种算法总是相等？ @chevron-down@</summary>
       <p>将行程分段。由拉格朗日中值定理，每段的平均速度都等于段内某一刻 $\xi_i$ 的瞬时速度。</p>
       $ s(t_i)-s(t_{i-1})=v(\xi_i)\,\Delta t_i $
       <p>逐段相加，左边的中间项全部抵消，右边是一个黎曼和。让最长一段的时长趋于零，就得到了上面的等式。</p>
       <p>把位置换成任意在 $[a,b]$ 上连续可导的函数 $F$，就是牛顿–莱布尼茨公式。</p>
       $ \int_a^b F'(x)\,\mathrm dx=F(b)-F(a) $
      </details>
      <p><strong>测速仪连续三次给出了正确答案。它没记录的，恰好是两次读数之间发生的事。</strong></p>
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

  <section class="story-ending">
    <h2>故事之后</h2>
    <details class="story-extra">
      <summary>知道每一刻的速度，能确定位置吗？ @chevron-down@</summary>
      <section class="scene">
        <div>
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
    </details>
    <details class="story-extra">
      <summary>从第 1 秒到第 3 秒，甲车走了多远？ @chevron-down@</summary>
      <section class="scene" id="ov-core">
        <div>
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
    </details>
    <details class="story-extra">
      <summary>哪一刻恰好达到平均速度？ @chevron-down@</summary>
      <section class="scene">
        <div>
          <p>回到两车出发后的头两秒。甲车走了 4 米，平均速度是 2&nbsp;米/秒，恰好等于第 1 秒末的速度。乙车呢？</p>
          <p>乙车两秒走了 5 米，平均速度是 2.5&nbsp;米/秒。第 1 秒末，它的速度只有 2&nbsp;米/秒。接下来半秒，车速均匀增加了 2&nbsp;米/秒。再过 0.125 秒，车速就增加了 0.5&nbsp;米/秒。乙车在 1.125 秒时达到平均速度。</p>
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
      <div class="story-coda">
        <h3>如果每次都在正中间呢？</h3>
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
      </div>
    </details>
    <a class="jump" href="#chapter8">再读微积分基本定理 @arrow-up-right@</a>
  </section>
</article>
