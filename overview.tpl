<article id="overview" aria-labelledby="ov-title">
 <aside class="ov-toc">
  <div><h1 id="ov-title">观其大略</h1><button type="button" aria-controls="ov-links" aria-expanded="false">目录 @chevron-down@</button></div>
  <div id="ov-links">
  <a href="#ov-start"><i>01</i>研究对象</a>
  <a href="#ov-questions"><i>02</i>研究内容</a>
  <a href="#ov-results" aria-label="03 研究结果（几个重要定理）"><i>03</i>研究结果</a>
  <a href="#ov-method" aria-label="04 研究方法（思想、理念、思维方式）"><i>04</i>研究方法</a>
  <a href="#ov-cases"><i>05</i>几个重要例子与反例</a>
  <a href="#ov-limits"><i>06</i>方法的适用范围</a>
  <a href="#ov-next"><i>07</i>一元微积分的后续发展</a>
  <a href="#ov-practice"><i>08</i>研究意义和实践应用</a>
  <a href="#ov-create"><i>09</i>重新发现自然对数</a>
  <a href="#ov-learn"><i>10</i>如何学习一个数学概念</a>
  </div>
 </aside>
 <div class="ov-book">
<figure class="course-map" id="course-map" aria-label="一元微积分的学习脉络">
 <div class="map-heading" role="heading" aria-level="2">一元微积分</div>
 <div class="map-foundation" role="group" aria-label="共同基础">
  <a href="#chapter1">实数体系</a>
  <a href="#ov-questions">映射、函数、数列</a>
  <a href="#chapter1">极限</a>
  <a href="#chapter2">连续</a>
 </div>
 <div class="map-branches">
  <!-- t=(x-16)/174. The left curve rises by 12t+252t²−168t³; the right height is 0.72 times its derivative. -->
  <div class="map-side">
   <a class="map-title" href="#chapter3">一元微分学</a>
   <div class="map-idea">局部的变化</div>
   <svg viewBox="0 0 204 138" role="img" aria-label="原函数 F 在 x 处的切线斜率等于 f(x)">
    <path class="map-axis" d="M16 6V114H198"/>
    <path class="map-limit" d="M45 99.78V114M161 20.22V114"/>
    <path class="map-guide" d="M103 60V114"/>
    <path class="map-curve" d="M16 108C74 104 132 16 190 12"/>
    <path class="map-tangent" d="M42.1 108.3L163.9 11.7"/>
    <circle cx="103" cy="60" r="4.6"/>
    <text x="28" y="26">F</text>
    <text class="map-mark" x="45" y="131">a</text>
    <text class="map-mark map-point" x="103" y="131">x</text>
    <text class="map-mark" x="161" y="131">b</text>
   </svg>
   <div class="map-topics">
    <div><a href="#formula2">导数</a><a href="#chapter3">微分</a></div>
    <div><a href="#chapter4">中值定理</a><a href="#chapter5">泰勒展开</a></div>
   </div>
  </div>
  <div class="map-side">
   <a class="map-title" href="#chapter6">一元积分学</a>
   <div class="map-idea">整体的累积</div>
   <svg viewBox="0 0 204 138" role="img" aria-label="导函数在 x 处的高度是 f(x)，阴影面积等于 F(b) 减 F(a)">
    <path class="map-area" d="M45 114V54.96Q103 -25.68 161 54.96V114Z"/>
    <path class="map-bound" d="M45 114V54.96M161 114V54.96"/>
    <path class="map-axis" d="M16 6V114H198"/>
    <path class="map-curve" d="M16 105.36Q103 -76.08 190 105.36"/>
    <path class="map-tangent" d="M103 14.64V114"/>
    <circle cx="103" cy="14.64" r="4.6"/>
    <text x="28" y="26">f</text>
    <text class="map-mark" x="45" y="131">a</text>
    <text class="map-mark map-point" x="103" y="131">x</text>
    <text class="map-mark" x="161" y="131">b</text>
   </svg>
   <div class="map-topics">
    <div><a href="#formula3">不定积分</a><a href="#formula4">定积分</a></div>
    <div><a href="#chapter6">原函数</a><a href="#chapter7">积分中值定理</a></div>
   </div>
  </div>
 </div>
 <div class="map-theorem">
  <a class="map-title" href="#chapter8">微积分基本定理</a>
  $ F'=f\;\Longrightarrow\;\int_a^b f(x)\,\mathrm dx=F(b)-F(a)$
  <figcaption>
   <span>在同一个 $x$ 处，左图的切线斜率 $F'(x)$ <span>等于右图的函数值 $f(x)$。</span></span>
   <span>从 $a$ 到 $b$，左图中函数 $F(x)$ 的变化值 <span>$F(b)-F(a)$ 等于右图的阴影面积。</span></span>
  </figcaption>
 </div>
</figure>
<section id="ov-start">
 <blockquote class="ov-quote">数学里面有很多有趣的研究对象，数学家研究这些对象、以及对象之间有哪些美妙的结构与性质。<cite>—— Spring</cite></blockquote>
 <h2><i>01</i><span>研究对象</span></h2>
 <p>一元微积分的主要研究对象是<strong>一元实函数</strong>。</p>
 <p>微分学研究函数在一点附近怎样变化，积分学研究如何把各小段的贡献累加起来。两者共同指向一个问题，<strong>局部的信息能在多大程度上决定整体？</strong></p>
 <p>知道一个函数在区间内每一点的导数，就能确定任意两点的函数值之差。再给定一点的函数值，整个函数便唯一确定了。</p>
 <h3 id="ov-principles">微积分的三个核心思想</h3>
 <div class="core-ideas">
  <div>
   <h4>极限</h4>
   <p>刻画无限逼近。无论允许的误差有多小，只要 $x$ 充分接近 $x_0$ 且不等于它，就能使 $f(x)$ 与 $A$ 的距离小于这个误差。</p>
   $ \lim_{x\to x_0}f(x)=A$
  </div>
  <div>
   <h4>微分</h4>
   <p>用线性函数近似局部变化。在可导点，用导数乘以自变量的增量来估计函数的增量。当 $\Delta x\to0$ 时，误差与 $\Delta x$ 的比值趋于零。</p>
   $ \Delta y=f'(x_0)\,\Delta x+o(\Delta x)$
  </div>
  <div>
   <h4>积分</h4>
   <p>从局部贡献求出整体的累积量。分割区间，取样求和。如果最大段长 $\lambda$ 趋于零时，各种分割和取样都给出同一个有限极限，这个极限就是定积分。</p>
   $ \int_a^b f(x)\,\mathrm dx=\lim_{\lambda\to0}\sum_{i=1}^n f(\xi_i)\,\Delta x_i$
  </div>
 </div>
 <h3>微积分基本定理</h3>
 <p>设 $f$ 在 $[a,b]$ 上连续，$F$ 是它的一个原函数。</p>
 <div class="core-unity">
  <div><strong>累积量的变化率</strong>
   $ \frac{\mathrm d}{\mathrm dx}\int_a^x f(t)\,\mathrm dt=f(x)$
   <p>上限 $x$ 向右移动一小步，新增的积分除以步长，就是这一小段上 $f$ 的平均值。步长趋于零时，平均值趋于 $f(x)$。</p>
  </div>
  <div><strong>变化率的累积</strong>
   $ \int_a^b F'(x)\,\mathrm dx=F(b)-F(a)$
   <p>把各小段上 $F$ 的变化值相加，中间各点的函数值一正一负，恰好抵消。最后只剩终点的 $F(b)$ 减去起点的 $F(a)$。</p>
  </div>
 </div>
</section>
<section id="ov-questions">
 <h2><i>02</i><span>研究内容</span></h2>
 <table><thead><tr><th>研究对象</th><th>核心问题</th></tr></thead><tbody>
 <tr><th><a href="#chapter1">实数</a></th><td>为什么单调有界的数列一定有极限？实数的完备性起了什么作用？</td></tr>
 <tr><th>映射、函数、数列</th><td>怎样用映射描述对应关系？函数和数列有哪些共同的性质？</td></tr>
 <tr><th><a href="#chapter1">极限</a></th><td>怎样把“无限接近”写成可以验证的条件？</td></tr>
 <tr><th><a href="#formula1">连续</a></th><td>自变量的变化足够小时，函数值的变化能否任意小？</td></tr>
 <tr><th><a href="#formula2">导数</a></th><td>怎样从平均变化率得到瞬时变化率？如何计算？</td></tr>
 <tr><th><a href="#chapter3">微分</a></th><td>何时能用线性函数近似函数的增量？可微与可导有什么关系？</td></tr>
 <tr><th><a href="#formula3">原函数与不定积分</a></th><td>已知变化率，怎样找出所有原函数？</td></tr>
 <tr><th><a href="#formula4">定积分</a></th><td>怎样用有限次求和逼近累积量，并确定它的精确值？</td></tr>
 <tr><th><a href="#formula5">微积分基本定理</a></th><td>为什么求导与积分可以互相还原？为什么还需要一个初值？</td></tr>
 </tbody></table>
 <h3>三种极限，同一个要求</h3>
 <p>要说明极限是 $A$，先让别人任意指定误差 $\varepsilon>0$。我们要找出相应的 $N$、$X$ 或 $\delta$，使满足中栏条件的所有输入都符合右栏的误差要求。</p>
 <table class="ov-limits"><thead><tr><th>趋近方式</th><th>输入条件</th><th>误差范围</th></tr></thead><tbody>
 <tr><th>$n\to\infty$</th><td>$n>N$</td><td>$\lvert a_n-A\rvert<\varepsilon$</td></tr>
 <tr><th>$x\to+\infty$</th><td>$x>X$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
 <tr><th>$x\to x_0$</th><td>$0<\lvert x-x_0\rvert<\delta$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
 </tbody></table>
 <p class="ov-aside">$N$ 为正整数，$X,\delta>0$。最后一行排除了 $x_0$ 本身，所以函数即使在该点没有定义，也可能有极限。</p>
</section>
<section id="ov-results">
 <h2><i>03</i><span>研究结果<small>（几个重要定理）</small></span></h2>
 <h3>怎样从局部认识整体？</h3>
 <div class="ov-list">
  <a href="#closedInterval"><canvas data-ov="extreme" role="img" aria-label="曲线取到上下界，经过中间各个高度"></canvas><div><strong>闭区间上连续函数的性质 @arrow-up-right@</strong><p>在闭区间上，连续函数一定能取到最大值和最小值。曲线也一定经过两条虚线之间的每一个高度。</p></div></a>
  <a href="#chapter4"><canvas data-ov="mvt" role="img" aria-label="弦与一条切线平行"></canvas><div><strong>拉格朗日中值定理 @arrow-up-right@</strong><p>若函数在闭区间上连续、在区间内部可导，整段的平均变化率就等于某一点的导数。图中橙色切线与连接两端点的虚线平行。</p></div></a>
  <a href="#chapter7"><canvas data-ov="avg" role="img" aria-label="水平线两边的面积盈亏相抵"></canvas><div><strong>积分中值定理 @arrow-up-right@</strong><p>连续函数在区间上的平均值，必是它在某一点的函数值。橙色虚线标出平均值。曲线在虚线上方多出的面积，恰好补足下方少的面积。</p></div></a>
  <a href="#chapter8"><canvas data-ov="ftc" role="img" aria-label="新添的窄条面积除以宽度近似于当前高度"></canvas><div><strong>微积分基本定理 @arrow-up-right@</strong><p>橙色窄条的面积除以宽度，就是这一段的平均高度。固定左端点 $x$，让宽度趋于零。若 $f$ 在 $x$ 处连续，平均高度就趋于 $f(x)$。这就是积分上限变化时，面积的变化率。</p></div></a>
 </div>
 <h3>怎样从变化率判断局部行为？</h3>
 <div class="ov-list">
  <a href="#lhopital"><canvas data-ov="ratio" role="img" aria-label="实线在原点的斜率是虚线斜率的两倍"></canvas><div><strong>洛必达法则 @arrow-up-right@</strong><p>对 $\frac00$ 或 $\frac{\infty}{\infty}$ 型极限，在满足定理条件时，若分子、分母的导数之比有极限，原比值也趋于同一极限。图中两条线都经过原点，实线在原点的斜率是虚线的两倍，所以两者函数值之比趋于 $2$。</p></div></a>
  <a href="#chapter5"><canvas data-ov="taylor" role="img" aria-label="正弦与三次泰勒多项式在零点附近贴合"></canvas><div><strong>泰勒公式 @arrow-up-right@</strong><p>实线是 $\sin x$，虚线是 $x-x^3/6$。两者在零点的函数值和前三阶导数都相同。离开零点后，两条线之间的高度差就是近似误差的绝对值。</p></div></a>
 </div>
 <h3 id="ov-rules">求导法则怎样变成积分方法？</h3>
 <div class="rule-pairs">
  <a href="#chain-rule">
   <strong>链式法则 @arrow-up-right@</strong>
   <p>求 $\sin(x^2)$ 的导数，先看它由哪两步组成。</p>
   <div class="rule-flow"><span>$x$</span><span class="rule-step">平方</span><span>$u=x^2$</span><span class="rule-step">取正弦</span><span>$y=\sin u$</span></div>
   <p>$y$ 对 $u$ 的导数是 $\cos u$，$u$ 对 $x$ 的导数是 <em>$2x$</em>。两者相乘，得到 $y$ 对 $x$ 的导数。</p>
   <div class="rule-eq">$\displaystyle\frac{\mathrm d}{\mathrm dx}\sin(x^2)=\cos(x^2)\cdot$<em>$2x$</em></div>
  </a>
  <a href="#substitution">
   <strong>换元积分法 @arrow-up-right@</strong>
   <p>反过来，怎样求 $\cos(x^2)\cdot 2x$ 的一个原函数？</p>
   <p>仍令 $u=x^2$。这时 <em>$2x\,\mathrm dx=\mathrm du$</em>，余弦里的 $x^2$ 也换成 $u$。</p>
   <div class="rule-eq">$\displaystyle\int\cos(x^2)\,$<em>$2x\,\mathrm dx$</em>$\displaystyle=\int\cos u\,$<em>$\mathrm du$</em></div>
   <p>积分得 $\sin u+C$。代回 $u=x^2$，就得到 $\sin(x^2)+C$。</p>
  </a>
  <a href="#by-parts">
   <strong>分部积分法 @arrow-up-right@</strong>
   <p>求 $\int x\cos x\,\mathrm dx$ 时，注意到 $\cos x$ 是 $\sin x$ 的导数。对乘积 $x\sin x$ 求导，恰好多出一项。</p>
   <div class="rule-eq">$(x\sin x)'=x\cos x+$<em>$\sin x$</em></div>
   <p>把多出的 <em>$\sin x$</em> 移到另一边再积分，原来的乘积就容易处理了。</p>
   $ \begin{aligned}\int x\cos x\,\mathrm dx&=x\sin x-\int\sin x\,\mathrm dx\\[4pt]&=x\sin x+\cos x+C.\end{aligned}$
  </a>
 </div>
</section>
<section id="ov-method">
 <h2><i>04</i><span>研究方法<small>（思想、理念、思维方式）</small></span></h2>
 <h3>把终点变成变量</h3>
 <p>要算一个定积分，为什么要把上限换成 $x$？固定上下限，得到的是一个数。让上限移动，就得到一个可以研究其变化的函数。若 $f$ 在 $[a,b]$ 上连续，则在内点有</p>
 $ \Phi(x)=\int_a^x f(t)\,\mathrm dt\quad\Longrightarrow\quad\Phi'(x)=f(x)$
 <p>这就找到了 $f$ 的一个原函数。任取另一个原函数 $F$，它与 $\Phi$ 只差一个常数。由 $\Phi(a)=0$ 得 $\Phi(x)=F(x)-F(a)$。令 $x=b$，便得到牛顿–莱布尼茨公式。</p>
 $ \int_a^b f(x)\,\mathrm dx=F(b)-F(a)$
 <h3>两个中值定理中的同一个思想</h3>
 <p>设 $a<b$。对闭区间上连续、开区间内可导的函数，拉格朗日中值定理给出某个 $\xi\in(a,b)$，使得</p>
 $ \frac{f(b)-f(a)}{b-a}=f'(\xi).$
 <p>左边是整段的平均变化率。若只要求 $f$ 在闭区间上连续，积分中值定理给出某个 $\eta\in(a,b)$，使得</p>
 $ \frac{1}{b-a}\int_a^b f(x)\,\mathrm dx=f(\eta).$
 <p>这里的平均是函数值的平均。两条定理说的是同一件事，<strong>整体的平均水平，可以在某一点实现。</strong></p>
 <p>若 $f'$ 也在闭区间上连续，把第二条定理用在 $f'$ 上，再用微积分基本定理，就得到了第一条的结论。</p>
 $ \frac{1}{b-a}\int_a^b f'(x)\,\mathrm dx=\frac{f(b)-f(a)}{b-a}$
 <h3>贯穿微积分的数学思想</h3>
 <table><thead><tr><th>数学思想</th><th>在微积分中的体现</th></tr></thead><tbody>
 <tr><th>离散与连续</th><td>把相邻两项的差逐个相加，中间项抵消，只剩首尾。在每个小区间用中值定理把差写成导数乘以段长，这些项的和就成了黎曼和。</td></tr>
 <tr><th>局部与整体</th><td>若区间内处处导数为正，由中值定理，任意两点间的割线斜率都为正。因此函数严格递增。</td></tr>
 <tr><th>有限与无限</th><td>用有限个矩形估计面积。当上下界的差能任意小时，面积就确定了。</td></tr>
 <tr><th>近似与精确</th><td>说完 $\sin x\approx x$，再问误差有多大。当 $x\to0$ 时，$(x-\sin x)/x^3\to1/6$。</td></tr>
 <tr><th>正向与逆向</th><td>从复合函数求导得到换元法，从乘积求导得到分部积分法。</td></tr>
 <tr><th>代数与几何</th><td>要找平行于弦的切线，先减去弦所在的直线。两端等高，就能用罗尔定理。</td></tr>
 <tr><th>特殊与一般</th><td>对二次函数，切线与弦平行的地方恰好在区间中点。换成一般光滑函数，这个点仍存在，却未必在正中。</td></tr>
 <tr><th>一元与多元</th><td>一元函数的微分用一个数乘以增量。自变量变成向量后，同样的问题引出了线性映射。</td></tr>
 <tr><th>存在与构造</th><td>连续函数在两端取值异号，区间内一定有零点。若中点还不是零点，就留下两端异号的那一半，继续二分。</td></tr>
 </tbody></table>
</section>
<section id="ov-cases">
 <h2><i>05</i><span>几个重要例子与反例</span></h2>
 <div class="ov-list">
  <div><canvas data-ov="square" role="img" aria-label="抛物线与切线的误差"></canvas><div><strong>$x^2$</strong><p>在原点，切线是横轴。曲线与切线的高度差恰好是 $x^2$，比步长的绝对值更快地趋于零。</p></div></div>
  <div><canvas data-ov="abs" role="img" aria-label="尖角处左右斜率不同"></canvas><div><strong>$\lvert x\rvert$</strong><p>在零点连续，左右导数却是 $-1$ 和 $1$。连续未必可导。</p></div></div>
  <div><canvas data-ov="cube" role="img" aria-label="曲线穿过水平切线"></canvas><div><strong>$x^3$</strong><p>在原点导数为零，函数却一直递增。驻点未必是极值点。</p></div></div>
  <div><canvas data-ov="hole" role="img" aria-label="零点有一个可填补的空洞"></canvas><div><strong>$\sin x/x$</strong><p>在零点没有定义，极限仍是 1。补上 $f(0)=1$，函数就连续了。</p></div></div>
  <div><canvas data-ov="osc" role="img" aria-label="振荡越来越密，幅度不缩小"></canvas><div><strong>$\sin(1/x)$</strong><p>靠近零点时，函数值反复达到 1 和 $-1$。有界未必有极限。</p></div></div>
  <div><canvas data-ov="pole" role="img" aria-label="双曲线两支在零点两侧无界"></canvas><div><strong>$1/x$</strong><p>零点两侧的反常积分分别发散。即使图像对称，$\int_{-1}^{1}\frac{\mathrm dx}{x}$ 仍不存在。</p></div></div>
  <div><canvas data-ov="ripple" role="img" aria-label="振荡被两条抛物线夹住"></canvas><div><strong>$x^2\sin(1/x)$，补 $f(0)=0$</strong><p>在原点，差商 $x\sin(1/x)$ 趋于 0，所以 $f'(0)=0$。但在附近，$f'(x)=2x\sin(1/x)-\cos(1/x)$，前一项趋于 0，后一项仍在振荡。可导未必导数连续。</p></div></div>
  <div><canvas data-ov="dense" role="img" aria-label="任意小区间都同时取到零和一，图为两排稠密点集的示意"></canvas><div><strong>狄利克雷函数</strong><p>有理点取 1，无理点取 0。任意小区间都能选到两种值，在 $[0,1]$ 上黎曼和可以恒为 1 或 0。图中两排点为示意。</p></div></div>
 </div>
</section>
<section id="ov-limits">
 <h2><i>06</i><span>方法的适用范围</span></h2>
 <p>一个近似能用到多远？先看一个可以把误差算清楚的例子。用 $y=x^2$ 在 $x=1$ 处的切线估计函数增量，有</p>
 $ \Delta y=2\Delta x+(\Delta x)^2.$
 <p>切线给出 $2\Delta x$，漏掉了 $(\Delta x)^2$。若允许的绝对误差是 $0.01$，步长就不能超过 $0.1$。同一条切线，能用多远取决于需要多准。</p>
 <p>一般地，函数在一点可微意味着</p>
 $ \Delta y=f'(x_0)\Delta x+o(\Delta x).$
 <p>这说明步长趋于零时，误差与步长的比值趋于零。若要为某个具体步长给出误差上界，还需要更多信息，例如附近二阶导数的界。</p>
 <a class="jump" href="#chapter5">泰勒公式与余项 @arrow-up-right@</a>
</section>
<section id="ov-next">
 <h2><i>07</i><span>一元微积分的后续发展</span></h2>
 <h3>微积分能做什么？又有哪些问题尚未解决？</h3>
 <p>微分让我们用线性函数研究局部变化，把变化率积分，就能求出函数在两个端点的值之差。换了研究对象，原来的定义还能用吗？</p>
 <table class="ov-horizons"><thead><tr><th>已有的方法</th><th>新的问题</th><th>进一步的发展</th></tr></thead><tbody>
 <tr><th>一元求导</th><td>从一点出发，不同方向上的变化率怎样统一描述？</td><td>多元微积分</td></tr>
 <tr><th>逐点求导</th><td>函数有尖角时，怎样借助分部积分来定义导数？</td><td>弱导数与广义函数</td></tr>
 <tr><th>黎曼积分</th><td>有理数处处稠密，总长度却为零。能否利用集合的大小来定义积分？</td><td>测度论与勒贝格积分</td></tr>
 <tr><th>有限维空间中的极限</th><td>把整个函数看作一个点，怎样衡量两个函数的距离？</td><td>泛函分析</td></tr>
 <tr><th>确定性的变化</th><td>布朗运动的轨迹几乎必然处处不可导，怎样沿这样的轨迹积分？</td><td>概率论与随机分析</td></tr>
 </tbody></table>
</section>
<section id="ov-practice">
 <h2><i>08</i><span>研究意义和实践应用</span></h2>
 <p>水箱里原有 10 升水，同时进水和排水。四分钟里，水量何时最多？最后还剩多少水？</p>
 <p>用进水流量减去排水流量，得到净流量。时间 $t$ 以分钟计，净流量 $q(t)$ 以升／分钟计。</p>
 $ q(t)=4-2t,\qquad 0\le t\le 4$
 <p>图中横轴上方表示水量增加，下方表示水量减少。</p>
 <figure class="ov-log"><canvas data-ov="flow" role="img" aria-label="净流量从正四降至负四，第 2 分钟末为零。前后两个三角形的面积都为四。"></canvas><figcaption>前两分钟增加 4 升，后两分钟减少 4 升。</figcaption></figure>
 <h3>看变化率，找出最大水量</h3>
 <p>第 2 分钟末，净流量由正变负，水量从增加转为减少。此时水箱里有 14 升水。要使水不溢出，水箱至少要能装下这 14 升。</p>
 <h3>进水和排水合起来，最后还剩多少水？</h3>
 $ V(4)=10+\int_0^4 (4-2t)\,\mathrm dt=10.$
 <p>如果只看起点和终点，水量没有变化。要决定水箱该做多大，恰恰要知道中间发生了什么。</p>
</section>
<section id="ov-create">
 <h2><i>09</i><span>重新发现自然对数</span></h2>
 <p>在普通的尺子上，从 1 到 2 走一格，从 2 到 4 走两格。两次都是翻倍。能不能重新安排刻度，让这两段一样长？</p>
 <h3>把要求写成等式</h3>
 <p>把翻倍推广到乘以任意正数 $y$。我们希望刻度移动多少，只取决于乘了几倍，与从哪里出发无关。记正数 $x$ 所在的刻度为 $L(x)$，规定 $L(1)=0$。从 $x$ 到 $xy$，就应当和从 1 到 $y$ 移动同样多。</p>
 $ L(xy)-L(x)=L(y)$
 <h3>找出满足条件的函数</h3>
 <p>假设 $L$ 可导。整把尺子等比例放大，仍满足上式，所以还要选定单位。取 $L'(1)=1$。固定 $x$，对 $y$ 求导，再令 $y=1$。</p>
 $ \begin{aligned}xL'(xy)&=L'(y),\\[3pt]xL'(x)&=L'(1)=1,\\[3pt]L'(x)&=\frac1x.\end{aligned}$
 <p>有了变化率和起点 $L(1)=0$，微积分基本定理就给出了这把尺子。</p>
 $ L(x)=\int_1^x\frac{\mathrm dt}{t}$
 <h3>验证乘法变成了加法</h3>
 <p>推到这里，我们知道满足要求的函数只能是它。它真的满足要求吗？把积分在 $x$ 处分开，后一段令 $t=xu$。</p>
 $ \begin{aligned}L(xy)&=L(x)+\int_x^{xy}\frac{\mathrm dt}{t}\\[4pt]&=L(x)+\int_1^y\frac{\mathrm du}{u}\\[4pt]&=L(x)+L(y).\end{aligned}$
 <figure class="ov-log"><canvas data-ov="log" role="img" aria-label="双曲线下从一到二与从二到四的面积相等"></canvas><figcaption>在曲线 $y=1/t$ 下，从 1 到 2 和从 2 到 4 的面积相等。每一小段的宽度加倍，对应的高度恰好减半。</figcaption></figure>
 <p>这就是<strong>自然对数</strong> $L(x)=\ln x$。在这把尺子上，乘以 2 就是向右移动 $\ln 2$，无论从哪里出发。刻度相加，刻度所对应的两个数就相乘。</p>
</section>
<section id="ov-learn">
 <h2><i>10</i><span>书本上，作者如何带我们去学习一个数学概念？</span></h2>
 <p>读到一个定义，先把它遮住。只看前面的问题，你会怎样定义这个概念？</p>
 <p>以导数为例。用位移除以时间间隔，可以算出平均速度。可是，要问某一刻的速度，直接让时间间隔等于零，除法就失去了意义。怎么办？</p>
 <ol class="discovery">
  <li><h3>从问题到定义</h3>
   <p>先取一段非零的时间，算出平均速度，再让这段时间趋于零。若平均速度趋于一个确定的有限值，就用这个极限定义瞬时速度。</p>
   <p>把时间换成自变量，把位置换成函数值，就得到导数的定义。只要下面的极限存在且有限，函数就在这一点可导。</p>
   $ f'(x_0)=\lim_{\Delta x\to0}\frac{f(x_0+\Delta x)-f(x_0)}{\Delta x}$
  </li>
  <li><h3>让例子检验定义中的条件</h3>
   <p>对 $f(x)=x^2$，从定义直接计算，得到</p>
   $ \frac{(x_0+\Delta x)^2-x_0^2}{\Delta x}=2x_0+\Delta x.$
   <p>从两侧趋近，结果都是 $2x_0$。换成 $f(x)=|x|$，在原点，左导数为 $-1$，右导数为 $1$。函数连续，导数却不存在。</p>
   <p>这也给出了一个判定准则。<strong>在区间内点，可导当且仅当左右导数都存在、有限且相等。</strong></p>
  </li>
  <li><h3>从基本例子到一般法则</h3>
   <p>算出 $x^2$ 和 $\sin x$ 的导数后，怎样求 $\sin(x^2)$ 的导数？先看平方怎样改变输入，再看正弦怎样改变结果。链式法则把这两步接起来。</p>
   $ \frac{\mathrm d}{\mathrm dx}\sin(x^2)=\cos(x^2)\cdot 2x$
   <p>掌握基本函数的导数，再看函数怎样由和、积、商与复合构成，就能处理一整类新函数。</p>
  </li>
  <li><h3>从一点的性质到区间上的定理</h3>
   <p>导数只看一点附近。如果区间内处处有 $f'(x)>0$，为什么整个函数严格递增？</p>
   <p>在区间内任取 $x_1<x_2$。拉格朗日中值定理给出两点之间的某个 $\xi$，使得</p>
   $ f(x_2)-f(x_1)=f'(\xi)(x_2-x_1)>0.$
   <p>两点可以任取，结论便适用于整个区间。这里起关键作用的是中值定理，它把局部的变化率与任意两点的函数值之差联系起来。</p>
  </li>
  <li><h3>沿着误差提出新问题</h3>
   <p>回看 $x^2$ 的差商。把等式乘回 $\Delta x$，就看见了切线近似漏掉的那一项。</p>
   $ \Delta y=2x_0\,\Delta x+(\Delta x)^2$
   <p>对一般函数，能不能用二阶导数补上二次项？再多知道几阶导数，又能多确定几项？这就走到了泰勒公式。</p>
   <p><strong>如果知道一个函数在一点的所有阶导数，就一定能还原它在附近的值吗？</strong></p>
   <details>
    <summary>一个光滑函数的反例 @chevron-down@</summary>
    $ f(x)=\begin{cases}\mathrm e^{-1/x^2},&x\ne0,\\0,&x=0.\end{cases}$
    <p>在零点以外，每次求导，结果都是 $\mathrm e^{-1/x^2}$ 乘以关于 $1/x$ 的多项式。当 $x\to0$ 时，指数因子比任何正整数次幂 $|x|^n$ 都更快趋于零。</p>
    <p>所以每次在原点用差商求下一阶导数，即使再除以 $x$，极限仍为零。它在原点的各阶导数都与零函数相同，却在原点以外处处为正。要用泰勒级数还原函数，还得证明余项随阶数增加而趋于零。</p>
   </details>
  </li>
 </ol>
 <a class="jump" href="#formulas">走进五个模块 @arrow-up-right@</a>
</section>
 </div>
</article>
