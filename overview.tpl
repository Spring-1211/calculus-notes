<article id="overview" aria-labelledby="ov-title">
 <aside class="ov-toc">
  <div><h1 id="ov-title">观其大略</h1><button type="button" aria-controls="ov-links" aria-expanded="false">目录 @chevron-down@</button></div>
  <div id="ov-links">
  <a href="#ov-start"><i>01</i>微积分研究什么</a>
  <a href="#ov-core"><i>02</i>位置与速度</a>
  <a href="#ov-questions"><i>03</i>基本概念</a>
  <a href="#ov-results"><i>04</i>重要定理</a>
  <a href="#ov-method"><i>05</i>数学思想</a>
  <a href="#ov-cases"><i>06</i>例子与反例</a>
  <a href="#ov-next"><i>07</i>微积分的延伸</a>
  <a href="#ov-create"><i>08</i>重新发现自然对数</a>
  </div>
 </aside>
 <div class="ov-book">
<section id="ov-start">
 <h2><i>01</i>微积分研究什么</h2>
 <p>一元微积分研究函数的变化与累积。以运动为例，求导从位置得到速度，积分从速度得到位移。</p>
 <div class="ov-pair">
  <a href="#formula2"><h3>微分学</h3><p>看一点，求变化率</p>
   <canvas data-ov="local" role="img" aria-label="切线斜率表示这一点的变化率"></canvas>
   <span>切线的斜率</span></a>
  <a href="#formula4"><h3>积分学</h3><p>看一段，求累积量</p>
   <canvas data-ov="sum" role="img" aria-label="图中阴影的面积表示累积量"></canvas>
   <span>曲线下的面积</span></a>
 </div>
 <div class="ov-unity"><a href="#formula5">微积分基本定理</a>
 <p>把变化率沿区间累积，就得到这段区间的净变化。</p>
 $ \int_a^b F'(x)\,\mathrm dx=F(b)-F(a)$
 <small>这里假设 $F$ 在 $[a,b]$ 上连续可导。</small></div>
</section>
<section id="ov-core">
 <h2><i>02</i>位置与速度</h2>
 <p>物体沿直线运动，位置 $s(t)=t^2$，速度 $v(t)=2t$。从第 1 秒末到第 3 秒末，位置增加了 8 米。速度图下的梯形面积也给出 8 米。</p>
 $ s(3)-s(1)=\int_1^3 2t\,\mathrm dt=8$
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
 <p>只知道速度，能恢复位置吗？把整条位置曲线上移十米，各处的斜率都没变。要确定位置，还得知道起点。</p>
 $ s(b)=s(1)+\int_1^b v(t)\,\mathrm dt$
</section>
<section id="ov-questions">
 <h2><i>03</i>基本概念</h2>
 <p>微分和积分都用到极限。求导时，让时间间隔趋于零。积分时，让最长一段的时长趋于零。</p>
 <table><thead><tr><th>概念</th><th>它说明什么</th></tr></thead><tbody>
 <tr><th><a href="#chapter1">实数</a></th><td>实数的完备性保证单调有界的实数列一定收敛。</td></tr>
 <tr><th>函数与数列</th><td>函数把每个输入映到唯一的输出。数列是以正整数为输入的函数。</td></tr>
 <tr><th><a href="#formula1">连续</a></th><td>当 $x\to x_0$ 时，$f(x)\to f(x_0)$。附近的趋势与这一点的值相符。</td></tr>
 <tr><th><a href="#formula2">导数</a></th><td>差商的有限极限给出瞬时变化率。可导一定连续。</td></tr>
 <tr><th>微分</th><td>用切线估计函数增量。一元函数在内点可导与可微等价。<br>$\Delta y=f'(x_0)\Delta x+o(\Delta x)$</td></tr>
 <tr><th><a href="#formula3">不定积分</a></th><td>找出导数等于 $f$ 的所有函数。在同一区间上，它们只差一个常数。</td></tr>
 <tr><th><a href="#formula4">定积分</a></th><td>当最大段长 $\lambda$ 趋于零，若任意分割与取样的黎曼和都趋于同一个有限值，这个值就是定积分。</td></tr>
 </tbody></table>
 $ \int_a^b f(x)\,\mathrm dx=\lim_{\lambda\to0}\sum_{i=1}^n f(\xi_i)\Delta x_i$
 <h3>三种极限，同一个要求</h3>
 <p>任给误差 $\varepsilon>0$，总能选出相应的 $N$、$X$ 或 $\delta$，使满足输入条件的每一项或每一个函数值都在误差范围内。</p>
 <table class="ov-limits"><thead><tr><th>趋近方式</th><th>输入条件</th><th>误差范围</th></tr></thead><tbody>
 <tr><th>$n\to\infty$</th><td>$n>N$</td><td>$\lvert a_n-A\rvert<\varepsilon$</td></tr>
 <tr><th>$x\to+\infty$</th><td>$x>X$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
 <tr><th>$x\to x_0$</th><td>$0<\lvert x-x_0\rvert<\delta$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
 </tbody></table>
 <p class="ov-aside">$N$ 为正整数，$X,\delta>0$。最后一行排除了 $x_0$ 本身，所以函数即使在该点没有定义，也可能有极限。</p>
</section>
<section id="ov-results">
 <h2><i>04</i>重要定理</h2>
 <div class="ov-list">
  <a href="#closedInterval"><canvas data-ov="extreme" role="img" aria-label="曲线取到上下界，经过中间各个高度"></canvas><div><strong>闭区间上连续函数的性质 @arrow-up-right@</strong><p>一定能取到最大值和最小值，也能取到两者之间的每个值。</p></div></a>
  <a href="#chapter4"><canvas data-ov="mvt" role="img" aria-label="弦与一条切线平行"></canvas><div><strong>拉格朗日中值定理 @arrow-up-right@</strong><p>闭区间上连续、开区间内可导，内部就有一条切线与连接两端的弦平行。</p></div></a>
  <a href="#chapter7"><canvas data-ov="avg" role="img" aria-label="水平线两边的面积盈亏相抵"></canvas><div><strong>积分中值定理 @arrow-up-right@</strong><p>连续函数在闭区间上一定取到它的平均值。图中水平线上下的两部分面积相等。</p></div></a>
  <a href="#chapter8"><canvas data-ov="ftc" role="img" aria-label="新添的窄条面积除以宽度近似于当前高度"></canvas><div><strong>微积分基本定理 @arrow-up-right@</strong><p>当积分上限移动时，新增面积除以新增宽度，得到这一段的平均高度。对连续函数，宽度趋于零时，平均高度趋于该点的函数值。</p></div></a>
  <a href="#chapter3"><canvas data-ov="chain" role="img" aria-label="输入经过两次局部伸缩"></canvas><div><strong>链式法则 @arrow-up-right@</strong><p>两次局部放大，倍数相乘。复合函数的导数等于外层在相应点的导数乘以内层导数。</p></div></a>
  <a href="#rules"><canvas data-ov="sub" role="img" aria-label="平方映射把等长小段变为不等长小段"></canvas><div><strong>换元积分法 @arrow-up-right@</strong><p>把链式法则反过来用。换元时既要换函数的自变量，也要换每一小段的宽度。</p></div></a>
  <a href="#rules"><canvas data-ov="parts" role="img" aria-label="曲线将单位正方形分为两块互补面积"></canvas><div><strong>分部积分法 @arrow-up-right@</strong><p>从乘积求导的两项中移出一项。图中正方形的面积减去上方那块，就得到下方那块。</p></div></a>
  <a href="#lhopital"><canvas data-ov="ratio" role="img" aria-label="两条曲线在零点附近分别接近斜率为二和一的直线"></canvas><div><strong>洛必达法则 @arrow-up-right@</strong><p>对满足条件的 $0/0$ 型极限，可用导数之比的极限求原比值的极限。</p></div></a>
  <a href="#chapter5"><canvas data-ov="taylor" role="img" aria-label="正弦与三次泰勒多项式在零点附近贴合"></canvas><div><strong>泰勒公式 @arrow-up-right@</strong><p>让多项式在一点逐阶匹配原函数的导数。余项告诉我们，离开这一点后近似有多准。</p></div></a>
 </div>
</section>
<section id="ov-method">
 <h2><i>05</i>数学思想</h2>
 <h3>把终点变成变量</h3>
 <p>固定起点，让积分上限移动。若 $f$ 在 $[a,b]$ 上连续，累积量在内点的变化率就是当前的函数值。</p>
 $ \Phi(x)=\int_a^x f(t)\,\mathrm dt\quad\Longrightarrow\quad\Phi'(x)=f(x)$
 <h3>把两个中值定理放在一起</h3>
 <p>设 $F$ 在 $[a,b]$ 上连续可导，$a<b$。由微积分基本定理和积分中值定理，存在 $\xi\in(a,b)$，使得</p>
 $ \frac{F(b)-F(a)}{b-a}=\frac{1}{b-a}\int_a^b F'(x)\,\mathrm dx=F'(\xi)$
 <p>在 $F$ 的图上，弦的斜率等于某一点的切线斜率。在 $F'$ 的图上，平均高度就是这一点的函数值。</p>
 <table><thead><tr><th>思考角度</th><th>怎样用在微积分里</th></tr></thead><tbody>
 <tr><th>离散与连续</th><td>把相邻两项的差逐个相加，中间项抵消，只剩首尾。积分恢复净变化，也能从这条恒等式推出。</td></tr>
 <tr><th>局部与整体</th><td>区间内处处导数为正，任取两点用中值定理，就能证明函数严格递增。</td></tr>
 <tr><th>有限与无限</th><td>用有限个矩形估计面积。当上下界的差能任意小时，面积就确定了。</td></tr>
 <tr><th>近似与精确</th><td>说完 $\sin x\approx x$，再问误差有多大。当 $x\to0$ 时，$(x-\sin x)/x^3\to1/6$。</td></tr>
 <tr><th>正向与逆向</th><td>从复合函数求导得到换元法，从乘积求导得到分部积分法。</td></tr>
 <tr><th>代数与几何</th><td>要找平行于弦的切线，先减去弦所在的直线。两端等高，就能用罗尔定理。</td></tr>
 <tr><th>特殊与一般</th><td>对抛物线，中点的切线平行于弦。换成一般光滑曲线，切点就未必在中间了。</td></tr>
 <tr><th>存在与构造</th><td>端点异号，连续函数一定有零点。反复二分，就能逐步确定一个零点的位置。</td></tr>
 </tbody></table>
</section>
<section id="ov-cases">
 <h2><i>06</i>例子与反例</h2>
 <div class="ov-list">
  <div><canvas data-ov="square" role="img" aria-label="抛物线与切线的误差"></canvas><div><strong>$x^2$</strong><p>在原点，切线是横轴。曲线与切线的高度差恰好是 $x^2$，比步长的绝对值更快地趋于零。</p></div></div>
  <div><canvas data-ov="abs" role="img" aria-label="尖角处左右斜率不同"></canvas><div><strong>$\lvert x\rvert$</strong><p>在零点连续，左右导数却是 $-1$ 和 $1$。连续未必可导。</p></div></div>
  <div><canvas data-ov="cube" role="img" aria-label="曲线穿过水平切线"></canvas><div><strong>$x^3$</strong><p>在原点导数为零，函数却一直递增。驻点未必是极值点。</p></div></div>
  <div><canvas data-ov="hole" role="img" aria-label="零点有一个可填补的空洞"></canvas><div><strong>$\sin x/x$</strong><p>在零点没有定义，极限仍是 1。补上 $f(0)=1$，函数就连续了。</p></div></div>
  <div><canvas data-ov="osc" role="img" aria-label="振荡越来越密，幅度不缩小"></canvas><div><strong>$\sin(1/x)$</strong><p>靠近零点时，函数值反复达到 1 和 $-1$。有界未必有极限。</p></div></div>
  <div><canvas data-ov="pole" role="img" aria-label="双曲线两支在零点两侧无界"></canvas><div><strong>$1/x$</strong><p>零点两侧的反常积分分别发散。即使图像对称，$\int_{-1}^{1}\frac{\mathrm dx}{x}$ 仍不存在。</p></div></div>
  <div><canvas data-ov="ripple" role="img" aria-label="振荡被两条抛物线夹住"></canvas><div><strong>$x^2\sin(1/x)$，补 $f(0)=0$</strong><p>两条抛物线夹住曲线，故 $f'(0)=0$。附近的导数含有 $-\cos(1/x)$，在零点不连续。</p></div></div>
  <div><canvas data-ov="dense" role="img" aria-label="任意小区间都同时取到零和一，图为两排稠密点集的示意"></canvas><div><strong>狄利克雷函数</strong><p>有理点取 1，无理点取 0。任意小区间都能选到两种值，在 $[0,1]$ 上黎曼和可以恒为 1 或 0。图中两排点为示意。</p></div></div>
 </div>
</section>
<section id="ov-next">
 <h2><i>07</i>微积分的延伸</h2>
 <p>一元微积分沿一个方向研究变化。改变研究对象，或放宽对函数的要求，就会遇到新的问题。</p>
 <table><thead><tr><th>方向</th><th>从哪里出发</th></tr></thead><tbody>
 <tr><th>多元微积分</th><td>一条山路有坡度。站在山坡上，往哪个方向走，上升最快？</td></tr>
 <tr><th>弱导数</th><td>曲线在尖角处没有切线。能否借用分部积分，把求导转到另一个光滑函数上？</td></tr>
 <tr><th>测度与积分</th><td>有理数在数轴上处处稠密，却能用总长度任意小的区间盖住。怎样衡量这类集合的大小？</td></tr>
 <tr><th>泛函分析</th><td>把整个函数看作空间里的一个点。两个函数之间的距离怎样定义？</td></tr>
 <tr><th>随机分析</th><td>布朗运动的轨迹几乎必然处处不可导。怎样沿这样的轨迹累积随机增量？</td></tr>
 </tbody></table>
</section>
<section id="ov-create">
 <h2><i>08</i>重新发现自然对数</h2>
 <p>能否设计一把尺子，让数值每次翻倍，刻度就前进相同的距离？再进一步，乘以任意固定的正数也有这个性质吗？</p>
 <h3>把要求写成等式</h3>
 <p>用 $L(x)$ 表示正数 $x$ 的刻度，把 1 放在零点。乘以 $y$ 时，从 $x$ 到 $xy$ 的刻度变化，应当等于从 1 到 $y$ 的刻度变化。</p>
 $ L(xy)-L(x)=L(y)$
 <h3>找出满足条件的函数</h3>
 <p>假设 $L$ 可导，用 $L'(1)=1$ 规定刻度单位。固定 $x$，对 $y$ 求导，再令 $y=1$。</p>
 $ xL'(xy)=L'(y)\quad\Longrightarrow\quad L'(x)=\frac1x$
 <p>有了变化率和起点 $L(1)=0$，微积分基本定理就给出了这把尺子。</p>
 $ L(x)=\int_1^x\frac{\mathrm dt}{t}$
 <h3>验证乘法变成了加法</h3>
 <p>把积分从 $x$ 处分开，后一段令 $t=xu$。</p>
 $ \begin{aligned}L(xy)&=L(x)+\int_x^{xy}\frac{\mathrm dt}{t}\\[4pt]&=L(x)+\int_1^y\frac{\mathrm du}{u}\\[4pt]&=L(x)+L(y).\end{aligned}$
 <figure class="ov-log"><canvas data-ov="log" role="img" aria-label="双曲线下从一到二与从二到四的面积相等"></canvas><figcaption>从 1 到 2，再从 2 到 4，宽度加倍，高度减半，面积相等。</figcaption></figure>
 <p>这把尺子就是<strong>自然对数</strong>。从一个希望保留的性质出发，我们找到了函数，又用面积解释了它为什么有这个性质。</p>
 <a class="jump" href="#formulas">走进五个模块 @arrow-up-right@</a>
</section>
 </div>
</article>
