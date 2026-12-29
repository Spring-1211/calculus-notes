<article id="overview" aria-labelledby="ov-title">
<section class="ov-open">
 <div>
  <h1 id="ov-title">观其大略</h1>
  <h2><i>01</i>我们在研究什么？</h2>
  <p>数学里有许多有趣的对象。我们研究它们的结构与性质，也寻找不同对象之间的联系。</p>
  <p>一元微积分研究一元实函数。面对一条曲线，我们可以问两个方向相反的问题。</p>
  <p class="ov-ask">放大一点，能看见怎样的变化？<br>走完整段，能从变化中恢复什么？</p>
 </div>
 <figure class="ov-map" aria-label="一元微积分的学习脉络">
  <a href="#chapter1">实数与映射<small>函数 · 数列</small></a>
  <a href="#formula1">极限与连续</a>
  <div class="ov-split">
   <div><strong>一元微分学</strong><canvas data-ov="local" role="img" aria-label="曲线在一点附近与切线相近"></canvas>
   <a href="#formula2">导数与微分</a><small><a href="#chapter4">中值定理</a> · <a href="#chapter5">泰勒展开</a></small></div>
   <div><strong>一元积分学</strong><canvas data-ov="sum" role="img" aria-label="在同一条曲线下累积面积"></canvas>
   <a href="#formula3">不定积分</a> · <a href="#formula4">定积分</a><small><a href="#chapter6">原函数</a> · <a href="#chapter7">积分中值定理</a></small></div>
  </div>
  <a href="#formula5">微积分基本定理<small>变化率的累积等于净变化</small></a>
 </figure>
</section>
<div class="ov-index" aria-label="观其大略目录">
 <a href="#ov-core">核心思想</a><a href="#ov-questions">研究问题</a><a href="#ov-results">重要定理</a><a href="#ov-method">思维方式</a><a href="#ov-cases">例与反例</a><a href="#ov-next">学科视野</a><a href="#ov-create">数学创造</a>
</div>
<section id="ov-core">
 <h2><i>02</i>微积分的三个核心思想</h2>
 <div class="ov-trio">
  <div><h3>极限</h3><p>无限逼近，意味着误差可以小到任意指定的程度。</p>
  $ \lim_{x\to x_0} f(x)=A$</div>
  <div><h3>微分</h3><p>在一点附近用直线近似曲线。误差比步长更快地趋于零。</p>
  $ \Delta y=f'(x_0)\Delta x+o(\Delta x)$</div>
  <div><h3>积分</h3><p>把区间切细，累加每一段的贡献。让最大段长 $\lambda$ 趋于零。</p>
  $ \int_a^b f(x)\,\mathrm dx=\lim_{\lambda\to0}\sum_{i=1}^n f(\xi_i)\Delta x_i$</div>
 </div>
 <div class="ov-duo">
  <div>
   <h3>两幅图，同一个数</h3>
   <p>沿直线运动，位置 $s(t)=t^2$，速度 $v(t)=2t$。从第 1 秒末到第 3 秒末，位置增加了 $9-1=8$ 米。速度图下的梯形面积也是 $8$。</p>
   $ s(3)-s(1)=\int_1^3 2t\,\mathrm dt=8$
   <p>若把终点移到 $b$，位置图上弦的斜率，正是速度图上等面积矩形的高度。</p>
   $ \frac{s(b)-s(1)}{b-1}=\frac{1}{b-1}\int_1^b v(t)\,\mathrm dt$
   <p>当 $b$ 趋近 1，弦趋近切线，平均速度趋近瞬时速度。换个方向看，累积量每增加一点，它的变化率就是当下的速度。</p>
  </div>
  <figure class="ov-lab">
   <div id="ov-values"></div>
   <canvas id="ov-motion" role="img" aria-label="位置图上的高度差与速度图下的面积"></canvas>
   <label>终点时刻<input type="range" id="ov-end" min="1" max="3" step=".01" value="3"><output for="ov-end"></output></label>
   <label>等分段数<input type="range" id="ov-n" min="1" max="32" value="4"><output for="ov-n"></output></label>
   <figcaption id="ov-note"></figcaption>
  </figure>
 </div>
 <div class="ov-prose">
  <h3>两个方向，差一个初值</h3>
  <p>设 $f$ 在 $[a,b]$ 上连续，$F'=f$。固定起点，把终点变成变量。累积量的导数在内点给回当前的函数值。</p>
  $ \Phi(x)=\int_a^x f(t)\,\mathrm dt\quad\Longrightarrow\quad\Phi'(x)=f(x)$
  <p>反过来，把变化率累积起来，得到的是净变化。整条曲线上下平移，导数不变，所以仅凭导数无法确定起点。</p>
  $ \int_a^b F'(x)\,\mathrm dx=F(b)-F(a)$
 </div>
</section>
<section id="ov-questions">
 <h2><i>03</i>问题怎样一个接一个生长？</h2>
 <table><thead><tr><th>研究对象</th><th>要回答的问题</th></tr></thead><tbody>
 <tr><th>实数</th><td>一列数单调上升又有上界，为什么一定有极限？实数的完备性保证它有上确界。</td></tr>
 <tr><th>映射</th><td>输入确定，输出怎样确定？实数列把正整数映到实数，一元实函数把实数集的某个子集映到实数。</td></tr>
 <tr><th>极限</th><td>逐项逼近、走向无穷远、靠近一点，怎样用同一种语言描述？</td></tr>
 <tr><th>连续</th><td>附近的趋势和这一点的值吻合吗？即 $\lim_{x\to x_0}f(x)=f(x_0)$。</td></tr>
 <tr><th>导数</th><td>变化有多快？若差商有有限极限，函数必连续。反过来为什么不行？</td></tr>
 <tr><th>微分</th><td>能用一条直线给出一阶近似吗？在一元函数的内点，可微与可导等价。</td></tr>
 <tr><th>不定积分</th><td>已知变化率，怎样求出所有原函数？为什么在同一区间只差常数？</td></tr>
 <tr><th>定积分</th><td>分割和取样都有无数种选择，凭什么得到同一个总量？</td></tr>
 <tr><th>基本定理</th><td>对整个区间求和，为什么只需要知道原函数在两个端点的值？</td></tr>
 </tbody></table>
 <h3>三种极限，一种承诺</h3>
 <p>先由别人任意指定 $\varepsilon>0$，再由我们选择门槛。过了门槛，所有符合条件的输入都要满足误差要求。</p>
 <table class="ov-limits"><thead><tr><th>趋近方式</th><th>选择门槛</th><th>保证</th></tr></thead><tbody>
 <tr><th>$n\to\infty$</th><td>$n>N$</td><td>$\lvert a_n-A\rvert<\varepsilon$</td></tr>
 <tr><th>$x\to+\infty$</th><td>$x>X$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
 <tr><th>$x\to x_0$</th><td>$0<\lvert x-x_0\rvert<\delta$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
 </tbody></table>
 <p class="ov-aside">$N$ 为正整数，$X,\delta>0$。输入限于定义域，且相应的趋近过程能够发生。最后一行特意去掉了 $x_0$，所以极限不取决于该点的函数值。</p>
</section>
<section id="ov-results">
 <h2><i>04</i>重要定理解决了什么？</h2>
 <div class="ov-gallery">
 <a href="#closedInterval"><canvas data-ov="extreme" role="img" aria-label="曲线取到上下界，经过中间各个高度"></canvas><strong>闭区间上连续函数的性质</strong>闭区间的紧致性与连续性保证最值能取到。区间的连通性与连续性保证中间的高度不遗漏。</a>
 <a href="#chapter3"><canvas data-ov="chain" role="img" aria-label="输入经过两次局部伸缩"></canvas><strong>链式法则</strong>局部先放大两倍，再放大三倍，总共放大六倍。复合函数的导数也是这样逐层相乘。</a>
 <a href="#chapter4"><canvas data-ov="mvt" role="img" aria-label="弦与一条切线平行"></canvas><strong>微分中值定理</strong>闭区间连续、开区间可导，就能在内部找到一条与弦平行的切线。</a>
 <a href="#lhopital"><canvas data-ov="ratio" role="img" aria-label="两条曲线在零点附近分别接近斜率为二和一的直线"></canvas><strong>洛必达法则</strong>两个量同时趋零时，在法则的条件下，可以用导数之比的极限求原比值的极限。</a>
 <a href="#chapter5"><canvas data-ov="taylor" role="img" aria-label="正弦与三次泰勒多项式在零点附近贴合"></canvas><strong>泰勒公式</strong>逐阶匹配导数，确定近似多项式。余项说明这种近似能有多准。</a>
 <a href="#rules"><canvas data-ov="sub" role="img" aria-label="平方映射把等长小段变为不等长小段"></canvas><strong>换元积分</strong>把链式法则倒过来读。换了刻度，每一小段的宽度也要跟着变。</a>
 <a href="#rules"><canvas data-ov="parts" role="img" aria-label="曲线将单位正方形分为两块互补面积"></canvas><strong>分部积分</strong>乘积求导产生两项。把一项移到另一边，正如从正方形里减去一块，得到另一块。</a>
 <a href="#chapter7"><canvas data-ov="avg" role="img" aria-label="水平线两边的面积盈亏相抵"></canvas><strong>积分中值定理</strong>曲线换成等面积矩形，矩形的高度就是平均值。连续函数一定取到这个值。</a>
 <a href="#chapter8"><canvas data-ov="ftc" role="img" aria-label="新添的窄条面积除以宽度近似于当前高度"></canvas><strong>微积分基本定理</strong>把终点移一点，累积量只多一条窄带。宽度趋零时，平均高度趋于该点的函数值。</a>
 </div>
</section>
<section id="ov-method">
 <h2><i>05</i>换个角度，定理就连起来了</h2>
 <div class="ov-prose">
 <p>微分中值定理谈斜率，积分中值定理谈高度。若 $F$ 在 $[a,b]$ 上连续可导，$a<b$，把第二个定理用在 $F'$ 上，就能把两式写成一行。</p>
 $ \frac{F(b)-F(a)}{b-a}=\frac{1}{b-a}\int_a^b F'(x)\,\mathrm dx=F'(\xi)$
 <p>同一个 $\xi\in(a,b)$，在一张图上是切点的横坐标，在另一张图上是曲线达到平均高度的地方。第一个等号来自微积分基本定理。</p>
 </div>
 <table><thead><tr><th>思考的方向</th><th>可以怎样做</th></tr></thead><tbody>
 <tr><th>离散与连续</th><td>先看相邻两项的差。差逐项相加，只剩首尾。把这个等式带到越来越细的分割上，就能看见牛顿–莱布尼茨公式。</td></tr>
 <tr><th>局部与整体</th><td>一点的导数为正，只描述附近。若区间上处处导数为正，任取两点用中值定理，就得到严格递增。</td></tr>
 <tr><th>有限与无限</th><td>用有限个矩形算上下界。能把两界的差压到任意小，才有理由相信总量已被确定。</td></tr>
 <tr><th>近似与精确</th><td>从 $\sin x\approx x$ 追问差多少。除以 $x^3$ 再看，$(x-\sin x)/x^3\to1/6$。</td></tr>
 <tr><th>正向与逆向</th><td>从乘积求导发现分部积分，从复合求导发现换元。倒过来想时，先找丢失的信息。</td></tr>
 <tr><th>代数与几何</th><td>要证明有一条切线平行于弦，先减去弦所在的直线。两端等高，就能用罗尔定理。</td></tr>
 <tr><th>特殊与一般</th><td>把抛物线换成任意光滑曲线。弦与切线平行的结论保留，切点却未必还在区间正中。</td></tr>
 <tr><th>一元与多元</th><td>把沿一条路的坡度换成山坡上各方向的坡度。哪一个方向上升最快？</td></tr>
 <tr><th>存在与构造</th><td>端点异号时，零点定理保证连续曲线穿过横轴。反复二分，就能逐步定位那个零点。</td></tr>
 </tbody></table>
</section>
<section id="ov-cases">
 <h2><i>06</i>一条曲线，分清两个概念</h2>
 <div class="ov-gallery ov-cases">
 <div><canvas data-ov="square" role="img" aria-label="抛物线与切线的误差"></canvas><strong>$x^2$</strong>在 1 附近，切线预测增量 $2\Delta x$，实际还多出 $(\Delta x)^2$。二次泰勒多项式恰好恢复整条曲线。</div>
 <div><canvas data-ov="abs" role="img" aria-label="尖角处左右斜率不同"></canvas><strong>$\lvert x\rvert$</strong>零点连续，左右导数却是 $-1$ 和 $1$。连续不保证可导。</div>
 <div><canvas data-ov="cube" role="img" aria-label="曲线穿过水平切线"></canvas><strong>$x^3$</strong>原点处切线水平，曲线却继续上升。驻点未必是极值点。</div>
 <div><canvas data-ov="hole" role="img" aria-label="零点有一个可填补的空洞"></canvas><strong>$\sin x/x$</strong>零点没有定义，极限仍为 1。要使它连续，只能把这个点补成 1。</div>
 <div><canvas data-ov="osc" role="img" aria-label="振荡越来越密，幅度不缩小"></canvas><strong>$\sin(1/x)$</strong>取值始终有界，零点附近却反复达到 1 和 $-1$，没有极限。</div>
 <div><canvas data-ov="pole" role="img" aria-label="双曲线两支在零点两侧无界"></canvas><strong>$1/x$</strong>两侧对称也不能抵消各自的发散。跨过零点的反常积分 $\int_{-1}^1\frac{\mathrm dx}{x}$ 不存在。</div>
 <div><canvas data-ov="ripple" role="img" aria-label="振荡被两条抛物线夹住"></canvas><strong>$x^2\sin(1/x)$，补 $f(0)=0$</strong>夹在两条抛物线之间，$f'(0)=0$。附近的导数却含有 $-\cos(1/x)$，在零点不连续。</div>
 <div><canvas data-ov="dense" role="img" aria-label="任意小区间都同时取到零和一，图为两排稠密点集的示意"></canvas><strong>狄利克雷函数</strong>有理点取 1，无理点取 0。每段都能选到两种值，在 $[0,1]$ 上黎曼和可恒为 0 或 1。两排点仅作示意。</div>
 </div>
</section>
<section id="ov-next">
 <h2><i>07</i>再往前，问题会怎样改变？</h2>
 <p>用导数找最省材料的尺寸，用积分从流量求总量，靠的都是把复杂的变化化成局部可算的小问题。换掉一个前提，就可能走进另一门学问。</p>
 <table><thead><tr><th>继续追问</th><th>走向何处</th></tr></thead><tbody>
 <tr><td>一个点附近有无穷多个方向，用什么代替切线？</td><th>多元微积分</th></tr>
 <tr><td>函数有尖角，还能把求导转移到光滑的测试函数上吗？</td><th>弱导数与广义函数</th></tr>
 <tr><td>有理数处处稠密，却可以用总长度任意小的区间盖住。怎样衡量一个点集的大小？</td><th>测度与勒贝格积分</th></tr>
 <tr><td>把整条函数曲线当成空间里的一个点，怎样定义距离与收敛？</td><th>泛函分析</th></tr>
 <tr><td>若运动轨迹像布朗运动那样粗糙，沿途的随机增量怎样累积？</td><th>随机分析</th></tr>
 </tbody></table>
</section>
<section id="ov-create" class="ov-prose">
 <h2><i>08</i>怎样创造一个数学概念？</h2>
 <p>先提出一个愿望。能不能造一把刻度尺，让每一次翻倍，都只需要在尺上前进同样的距离？</p>
 <h3>把愿望写成条件</h3>
 <p>把「翻倍」推广到乘以任意正数。希望乘以 $y$ 时走过的距离只由 $y$ 决定。把 1 放在刻度零点，记刻度为 $L$，就要求</p>
 $ L(xy)=L(x)+L(y),\qquad x,y>0.$
 <p>只规定翻倍还不够。把 1、2、4、8 依次标在刻度 0、1、2、3 上，沿两个方向继续，再把每段均匀细分。翻倍总能前进一格，可乘以 3 呢？</p>
 <p>从 1 到 3 要走一格半，从 3 到 9 却要走一又八分之五格。同样乘以 3，走过的距离取决于起点。这把尺子还不合格。</p>
 <h3>让条件逼出候选函数</h3>
 <p>假设刻度可导，取 $L'(1)=1$ 定下单位。固定 $x$，把等式两边对 $y$ 求导，再取 $y=1$。</p>
 $ \begin{aligned}xL'(xy)&=L'(y),\\[4pt]xL'(x)&=1.\end{aligned}$
 <p>于是 $L'(x)=1/x$。起点和变化率都知道了，微积分基本定理只给我们留下一种可能。</p>
 <div class="ov-key">$ L(x)=\int_1^x\frac{\mathrm dt}{t}$</div>
 <h3>倒回来验证</h3>
 <p>这个面积真的有我们要的性质吗？把积分在 $x$ 处分开，第二段令 $t=xu$。</p>
 $ \begin{aligned}L(xy)&=L(x)+\int_x^{xy}\frac{\mathrm dt}{t}\\[4pt]&=L(x)+\int_1^y\frac{\mathrm du}{u}\\[4pt]&=L(x)+L(y).\end{aligned}$
 <figure class="ov-log"><canvas data-ov="log" role="img" aria-label="双曲线下，从一到二与从二到四所围的面积相等"></canvas>
 <figcaption>$y=1/t$ 下，从 1 到 2 和从 2 到 4，两块面积相等。</figcaption></figure>
 <p>每一小段的宽度放大 $x$ 倍，高度恰好缩到原来的 $1/x$。面积保持不变。<strong>我们刚刚从一把尺子的要求，重新发现了自然对数。</strong></p>
 <p>从问题提炼定义，用例子和反例检查条件。从定义算出必要性质，借它构造候选对象，再回到定义验证。到这里，存在性和唯一性就都清楚了。</p>
 <p class="ov-ask">再问一步。若只要求 $L$ 严格递增，将单位改定为 $L(2)=1$，能否绕开求导，用有理数次幂逼近任意正数，确定整把尺子？</p>
 <a class="jump" href="#formulas">走进五个模块 @arrow-up-right@</a>
</section>
</article>
