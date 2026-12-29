<article id="overview" aria-labelledby="ov-title">
 <aside class="ov-toc">
  <div><h1 id="ov-title">观其大略</h1><button type="button" aria-controls="ov-links" aria-expanded="false">目录 @chevron-down@</button></div>
  <div id="ov-links">
  <a href="#ov-start"><i>01</i>研究对象</a>
  <a href="#ov-core">一个具体的例子</a>
  <a href="#ov-questions"><i>02</i>研究内容</a>
  <a href="#ov-results" aria-label="03 研究结果（几个重要定理）"><i>03</i>研究结果</a>
  <a href="#ov-method" aria-label="04 研究方法（思想、理念、思维方式）"><i>04</i>研究方法</a>
  <a href="#ov-cases"><i>05</i>几个重要例子与反例</a>
  <a href="#ov-limits"><i>06</i>方法的适用范围</a>
  <a href="#ov-next"><i>07</i>一元微积分的后续发展</a>
  <a href="#ov-practice"><i>08</i>研究意义和实践应用</a>
  <a href="#ov-create"><i>09</i>重新发现自然对数</a>
  </div>
 </aside>
 <div class="ov-book">
<section id="ov-start">
 <blockquote class="ov-quote">数学里面有很多有趣的研究对象，数学家研究这些对象、以及对象之间有哪些美妙的结构与性质。<cite>—— Spring</cite></blockquote>
 <h2><i>01</i><span>研究对象</span></h2>
 <p>一元微积分的主要研究对象是一元实函数。比如，一辆车沿直线行驶，它的位置就是时间的函数。已知位置随时间变化的规律，怎样求出某一刻的速度？反过来，已知每一刻的速度，怎样求出一段时间内的位移？</p>
 <div class="ov-pair">
  <a href="#formula2"><h3>微分学</h3><p>从位置求速度</p>
   <canvas data-ov="local" role="img" aria-label="切线斜率表示这一点的变化率"></canvas>
   <span>位置图上切线的斜率</span></a>
  <a href="#formula4"><h3>积分学</h3><p>从速度求位移</p>
   <canvas data-ov="sum" role="img" aria-label="图中阴影的面积表示累积量"></canvas>
   <span>速度图下的有向面积</span></a>
 </div>
 <div class="ov-unity"><a href="#formula5">微积分基本定理</a>
 <p>把变化率沿区间累积，得到的就是终值减去初值。</p>
 $ \int_a^b F'(x)\,\mathrm dx=F(b)-F(a)$
 <small>这里假设 $F$ 在 $[a,b]$ 上连续可导。</small></div>
</section>
<section id="ov-core">
 <h2><span>一个具体的例子</span></h2>
 <p>设位置 $s(t)=t^2$，时间以秒计，位置以米计。从第 1 秒末到第 3 秒末，车从 1 米处开到 9 米处，位移是 8 米。</p>
 <p>只看速度 $v(t)=2t$，也能算出这 8 米。把两秒分成许多小段，每段用起始速度乘以时长，估计这段位移。画在速度图上，这个乘积就是一个小矩形的面积。分得越细，矩形的总面积越接近梯形的面积。</p>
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
 <p>为什么只凭速度能算出位移，却算不出位置？把位置曲线整体上移十米，每一处的斜率都没变。要知道车在第 $b$ 秒末的位置，还得知道它在第 1 秒末的位置。</p>
 $ s(b)=s(1)+\int_1^b v(t)\,\mathrm dt$
</section>
<section id="ov-questions">
 <h2><i>02</i><span>研究内容</span></h2>
 <p>求瞬时速度，盯住一个时刻，让计算平均速度的时间间隔趋于零。求位移，保留整段时间，让最长一段的时长趋于零。两种做法用到的都是极限。</p>
 <table><thead><tr><th>研究对象</th><th>研究问题</th></tr></thead><tbody>
 <tr><th><a href="#chapter1">实数</a></th><td>一个数列单调递增又有上界，为什么一定能在实数中找到它的极限？</td></tr>
 <tr><th>函数与数列</th><td>数列的下标取正整数，函数的自变量可以取遍一个区间。怎样用映射统一描述两者？</td></tr>
 <tr><th><a href="#chapter1">极限</a></th><td>怎样保证从某一项起，后面所有项与目标值的距离都小于指定的误差？</td></tr>
 <tr><th><a href="#formula1">连续</a></th><td>当 $x$ 趋近 $x_0$，$f(x)$ 的极限是否存在？它是否恰好等于 $f(x_0)$？</td></tr>
 <tr><th><a href="#formula2">导数</a></th><td>把两个点逐渐靠拢，割线的斜率能否趋于一个确定的有限值？</td></tr>
 <tr><th><a href="#chapter3">微分</a></th><td>用切线估计函数的增量，误差能否比自变量的增量更快地趋于零？</td></tr>
 <tr><th><a href="#formula3">不定积分</a></th><td>已知变化率，怎样找出所有原函数？为什么它们在同一区间上只差一个常数？</td></tr>
 <tr><th><a href="#formula4">定积分</a></th><td>当最长一段的长度趋于零时，分割方式和取样点的选择还会影响总量吗？</td></tr>
 <tr><th><a href="#formula5">基本定理</a></th><td>计算整个区间的累积量，为什么只需知道原函数在两个端点的值？</td></tr>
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
 <div class="ov-list">
  <a href="#closedInterval"><canvas data-ov="extreme" role="img" aria-label="曲线取到上下界，经过中间各个高度"></canvas><div><strong>闭区间上连续函数的性质 @arrow-up-right@</strong><p>函数在闭区间上连续，就一定能取到最大值和最小值。两者之间的每一个值也都能取到。</p></div></a>
  <a href="#chapter4"><canvas data-ov="mvt" role="img" aria-label="弦与一条切线平行"></canvas><div><strong>拉格朗日中值定理 @arrow-up-right@</strong><p>若函数在闭区间上连续、在区间内部可导，至少有一点的瞬时变化率等于整段的平均变化率。图上，这一点的切线与弦平行。</p></div></a>
  <a href="#chapter7"><canvas data-ov="avg" role="img" aria-label="水平线两边的面积盈亏相抵"></canvas><div><strong>积分中值定理 @arrow-up-right@</strong><p>把曲线高出水平线的部分填到低于水平线的地方，恰好填平时，水平线的高度就是平均值。连续性保证曲线能达到这个高度。</p></div></a>
  <a href="#chapter8"><canvas data-ov="ftc" role="img" aria-label="新添的窄条面积除以宽度近似于当前高度"></canvas><div><strong>微积分基本定理 @arrow-up-right@</strong><p>当积分上限移动时，新增面积除以新增宽度，得到这一段的平均高度。对连续函数，宽度趋于零时，平均高度趋于该点的函数值。</p></div></a>
  <a href="#chapter3"><canvas data-ov="chain" role="img" aria-label="输入经过两次局部伸缩"></canvas><div><strong>链式法则 @arrow-up-right@</strong><p>若输入的微小变化经过第一步放大到 2 倍，第二步再放大到 3 倍，合起来就是 6 倍。复合函数的导数正是这样逐层相乘的。</p></div></a>
  <a href="#rules"><canvas data-ov="sub" role="img" aria-label="平方映射把等长小段变为不等长小段"></canvas><div><strong>换元积分法 @arrow-up-right@</strong><p>把 $[0,1]$ 等分，平方后，各段宽度就不同了。换元 $u=x^2$ 时，$\mathrm du=2x\,\mathrm dx$ 正体现了这种伸缩。</p></div></a>
  <a href="#rules"><canvas data-ov="parts" role="img" aria-label="曲线将单位正方形分为两块互补面积"></canvas><div><strong>分部积分法 @arrow-up-right@</strong><p>同一条曲线把正方形分成两块。一块竖着切，另一块横着切。两块合起来是整个正方形，用已知的一块就能算出另一块。代数上，这一步来自对乘积求导公式两边积分。</p></div></a>
  <a href="#lhopital"><canvas data-ov="ratio" role="img" aria-label="两条曲线在零点附近分别接近斜率为二和一的直线"></canvas><div><strong>洛必达法则 @arrow-up-right@</strong><p>两个函数都趋于零时，它们的比值取决于谁趋近得更快。在法则适用的条件下，可以转而求两个导数之比的极限。</p></div></a>
  <a href="#chapter5"><canvas data-ov="taylor" role="img" aria-label="正弦与三次泰勒多项式在零点附近贴合"></canvas><div><strong>泰勒公式 @arrow-up-right@</strong><p>先让多项式和原函数在一点有相同的值，再让一阶、二阶乃至更高阶导数依次相等。余项衡量近似的误差。</p></div></a>
 </div>
</section>
<section id="ov-method">
 <h2><i>04</i><span>研究方法<small>（思想、理念、思维方式）</small></span></h2>
 <h3>把终点变成变量</h3>
 <p>要算一个定积分，为什么要把上限换成 $x$？固定上下限，得到的是一个数。让上限移动，就得到一个可以研究其变化的函数。若 $f$ 在 $[a,b]$ 上连续，则在内点有</p>
 $ \Phi(x)=\int_a^x f(t)\,\mathrm dt\quad\Longrightarrow\quad\Phi'(x)=f(x)$
 <p>这就找到了 $f$ 的一个原函数。若另一个原函数为 $F$，由 $\Phi(a)=0$ 可知 $\Phi(x)=F(x)-F(a)$。令 $x=b$，就回到了开篇的公式。</p>
 <h3>把两个中值定理放在一起</h3>
 <p>设 $F$ 在 $[a,b]$ 上连续可导，$a<b$。由微积分基本定理和积分中值定理，存在 $\xi\in(a,b)$，使得</p>
 $ \frac{F(b)-F(a)}{b-a}=\frac{1}{b-a}\int_a^b F'(x)\,\mathrm dx=F'(\xi)$
 <p>回到位置与速度的例子。左边是位移除以时间，中间是速度的平均值，右边是某一刻的瞬时速度。位置图上切线与弦平行的那一刻，恰好也是速度达到平均值的那一刻。</p>
 <table><thead><tr><th>数学思想</th><th>数学思维方式</th></tr></thead><tbody>
 <tr><th>离散与连续</th><td>把相邻两项的差逐个相加，中间项抵消，只剩首尾。在每个小区间用中值定理把差写成导数乘以段长，这些项的和就成了黎曼和。</td></tr>
 <tr><th>局部与整体</th><td>若区间内处处导数为正，由中值定理，任意两点间的割线斜率都为正。因此函数严格递增。</td></tr>
 <tr><th>有限与无限</th><td>用有限个矩形估计面积。当上下界的差能任意小时，面积就确定了。</td></tr>
 <tr><th>近似与精确</th><td>说完 $\sin x\approx x$，再问误差有多大。当 $x\to0$ 时，$(x-\sin x)/x^3\to1/6$。</td></tr>
 <tr><th>正向与逆向</th><td>从复合函数求导得到换元法，从乘积求导得到分部积分法。</td></tr>
 <tr><th>代数与几何</th><td>要找平行于弦的切线，先减去弦所在的直线。两端等高，就能用罗尔定理。</td></tr>
 <tr><th>特殊与一般</th><td>对二次函数，切线与弦平行的地方恰好在区间中点。换成一般光滑函数，这个点仍存在，却未必在正中。</td></tr>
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
 <p>学过一元微积分，再把熟悉的问题改一点。把一条路换成一片山坡，把一个数换成一个函数，原来的方法还管用吗？</p>
 <table><thead><tr><th>方向</th><th>从哪里出发</th></tr></thead><tbody>
 <tr><th>多元微积分</th><td>一条山路有坡度。站在山坡上，往哪个方向走，上升最快？</td></tr>
 <tr><th>弱导数</th><td>曲线在尖角处没有切线。能否借用分部积分，把求导转到另一个光滑函数上？</td></tr>
 <tr><th>测度与积分</th><td>有理数在数轴上处处稠密，却能用总长度任意小的区间盖住。怎样衡量这类集合的大小？</td></tr>
 <tr><th>泛函分析</th><td>把整个函数看作空间里的一个点。两个函数之间的距离怎样定义？</td></tr>
 <tr><th>随机分析</th><td>布朗运动的轨迹几乎必然处处不可导。怎样沿这样的轨迹累积随机增量？</td></tr>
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
 <h3>算净变化，求出剩余水量</h3>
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
 <a class="jump" href="#formulas">走进五个模块 @arrow-up-right@</a>
</section>
 </div>
</article>
