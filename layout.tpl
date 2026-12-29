<!doctype html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>一元微积分 · 高等数学</title><style>/*css*/</style>
<header><div class="wrap"><a class="brand" href="#overview" aria-label="一元微积分"><i>∫</i><span>一元微积分</span></a><nav><a href="#overview">观其大略</a><a href="#formulas">五个模块</a><a href="#ideas">基础知识</a><a href="#reference">常见公式</a><a href="#story">一个故事</a></nav>
<div class="reading-tools">
<button type="button" id="theme" title="切换明暗主题" aria-label="切换明暗主题">@moon@@sun@</button>
<button type="button" id="fullscreen" title="全屏阅读" aria-label="全屏阅读" aria-pressed="false">@maximize@@minimize@</button>
</div></div></header>
<main class="wrap" id="top">
<!--overview-->
<div id="formulas" hidden>
<section id="formula1" class="workspace">
<div class="copy"><div class="topic-line"><div class="ordinal">01</div><h2 data-topic="0">极限与连续</h2></div>
<div class="math">$ \lim_{x\to x_0} f(x)=f(x_0)$</div>
<div class="relation">$ \lim_{x\to x_0^-} f(x)=\lim_{x\to x_0^+} f(x)=\lim_{x\to x_0} f(x)=f(x_0)$</div>
<dl class="notes">
<dt>点连续</dt><dd>当 $\Delta x\to0$ 时，$\Delta y\to0$。</dd>
<dt>开区间连续</dt><dd>在 $(a,b)$ 内的每一点都连续。</dd>
<dt>闭区间连续</dt><dd>内点连续，左端点右连续，右端点左连续。</dd>
</dl>
<a class="jump" href="#closedInterval">闭区间上连续函数的性质 @arrow-up-right@</a></div>
<figure><div class="readout"></div><div class="chart"><canvas aria-label="函数图像" role="img"></canvas><div class="marks" aria-hidden="true"></div></div>
<div class="control"><label><span class="param"></span><input type="range"><output></output></label><button class="reset" title="恢复初始值" aria-label="恢复初始值">@rotate-ccw@</button></div>
<figcaption class="guide" id="guide0"><span>$\Delta x=x-x_0$，$\Delta y=f(x_0+\Delta x)-f(x_0)$。</span><span>让橙点从左右两侧靠近绿点，观察两点的高度差是否趋于零。</span></figcaption></figure></section>
<section id="formula2" class="workspace">
<div class="copy"><div class="topic-line"><div class="ordinal">02</div><h2 data-topic="1">导数与微分</h2></div>
<div class="math">$ \begin{aligned}f'(x_0)&=\lim_{\Delta x\to0}\frac{\Delta y}{\Delta x}\\[7pt]&=\lim_{\Delta x\to0}\frac{f(x_0+\Delta x)-f(x_0)}{\Delta x}\end{aligned}$</div>
<div class="relation">$ \Delta y=\mathrm{d}y+o(\Delta x),\qquad \mathrm{d}y=f'(x_0)\,\Delta x$</div>
<dl class="notes">
<dt>导数</dt><dd>固定 $x_0$，让另一点沿曲线靠近它。若割线斜率趋于同一个有限值，这个值就是 $f'(x_0)$。</dd>
<dt>微分</dt><dd>横坐标改变 $\Delta x$ 时，曲线与切线的纵向增量分别为 $\Delta y$ 和 $\mathrm{d}y$。</dd>
</dl>
<a class="jump" href="#chapter3">从局部线性化到求导法则 @arrow-up-right@</a></div>
<figure><div class="readout"></div><div class="chart"><canvas aria-label="函数图像" role="img"></canvas><div class="marks" aria-hidden="true"></div></div>
<div class="control"><label><span class="param"></span><input type="range"><output></output></label><button class="reset" title="恢复初始值" aria-label="恢复初始值">@rotate-ccw@</button></div>
<figcaption class="guide" id="guide1"><span>橙色虚线是割线，绿色实线是切线。两点靠近时，割线斜率趋近切线斜率。</span><span>$\Delta x=0$ 时差商无定义。绿色切线的斜率是差商在 $\Delta x\to0$ 时的极限。</span></figcaption></figure></section>
<section id="formula3" class="workspace">
<div class="copy"><div class="topic-line"><div class="ordinal">03</div><h2 data-topic="2">不定积分、原函数</h2></div>
<div class="math">$ \int f(x)\,\mathrm{d}x=F(x)+C$</div>
<div class="relation">$ F'(x)=f(x)\quad\Longrightarrow\quad [F(x)+C]'=f(x)$</div>
<dl class="notes">
<dt>原函数</dt><dd>在一个区间上，若 $F'=f$，就称 $F$ 为 $f$ 的原函数。</dd>
<dt>不定积分</dt><dd>同一区间上，$f$ 的任意两个原函数之差为常数。令 $C$ 取遍实数，就得到全部原函数。</dd>
</dl>
<a class="jump" href="#chapter6">原函数为什么只差一个常数 @arrow-up-right@</a></div>
<figure><div class="readout"></div><div class="chart"><canvas aria-label="函数图像" role="img"></canvas><div class="marks" aria-hidden="true"></div></div>
<div class="control"><label><span class="param"></span><input type="range"><output></output></label><button class="reset" title="恢复初始值" aria-label="恢复初始值">@rotate-ccw@</button></div>
<figcaption class="guide" id="guide2"><span>绿线为 $F$，橙线为 $F+C$。改变 $C$ 只会上下平移曲线，各点的切线斜率保持不变。</span><span>$C=0$ 时，两条曲线重合。</span></figcaption></figure></section>
<section id="formula4" class="workspace">
<div class="copy"><div class="topic-line"><div class="ordinal">04</div><h2 data-topic="3">定积分：黎曼和的极限</h2></div>
<div class="math">$ \int_a^b f(x)\,\mathrm{d}x=\lim_{\lambda\to0}\sum_{i=1}^n f(\xi_i)\,\Delta x_i$</div>
<div class="relation">$ \Delta x_i=x_i-x_{i-1},\qquad \lambda=\max_{1\le i\le n}\Delta x_i$</div>
<dl class="notes">
<dt>黎曼和</dt><dd>把 $[a,b]$ 分成 $n$ 段，在每段 $[x_{i-1},x_i]$ 中任选一点 $\xi_i$，将 $f(\xi_i)\,\Delta x_i$ 相加。</dd>
<dt>定积分</dt><dd>当 $\lambda\to0$ 时，若无论怎样分割和取点，黎曼和都趋于同一有限值，该值就是定积分。</dd>
</dl>
<a class="jump" href="#chapter7">黎曼和与平均高度 @arrow-up-right@</a></div>
<figure><div class="readout"></div><div class="chart"><canvas aria-label="函数图像" role="img"></canvas><div class="marks" aria-hidden="true"></div></div>
<div class="control"><label><span class="param"></span><input type="range"><output></output></label><button class="reset" title="恢复初始值" aria-label="恢复初始值">@rotate-ccw@</button></div>
<figcaption class="guide" id="guide3"><span>每个矩形取小区间中点处的函数值为高。当 $n\to\infty$ 时，矩形总面积 $S_n$ 趋于曲线下的面积 $I$。</span></figcaption></figure></section>
<section id="formula5" class="workspace">
<div class="copy"><div class="topic-line"><div class="ordinal">05</div><h2 data-topic="4">微积分基本定理<span class="subtitle">微分与积分的联系</span></h2></div>
<div class="math">$ \int_a^b f(x)\,\mathrm{d}x=F(b)-F(a)$</div>
<div class="relation">$ \Phi(x)=\int_a^x f(t)\,\mathrm{d}t \quad\Longrightarrow\quad \Phi'(x)=f(x)$</div>
<dl class="notes">
<dt>积分与求导</dt><dd>设 $f$ 在 $[a,b]$ 上连续。对任意 $x\in(a,b)$，累积量的变化率就是 $f(x)$。</dd>
<dt>计算定积分</dt><dd>若 $F'=f$，则 $\Phi$ 与 $F$ 只差一个常数。由 $\Phi(a)=0$ 得 $\Phi(b)=F(b)-F(a)$。</dd>
</dl>
<a class="jump" href="#chapter8">微积分基本定理 @arrow-up-right@</a></div>
<figure><div class="readout"></div><div class="chart"><canvas aria-label="函数图像" role="img"></canvas><div class="marks" aria-hidden="true"></div></div>
<div class="control"><label><span class="param"></span><input type="range"><output></output></label><button class="reset" title="恢复初始值" aria-label="恢复初始值">@rotate-ccw@</button></div>
<figcaption class="guide" id="guide4"><span>阴影面积是 $\Phi(b)$。右端点移动时，面积的变化率 $\Phi'(b)$ 等于橙色线段的高度 $f(b)$。</span></figcaption></figure></section>
</div><section id="ideas"><div id="mobilebar"><button id="menu" aria-haspopup="dialog">@panel-left@ 目录</button><span></span></div>
<aside id="rail"></aside><dialog id="drawer" aria-label="章节目录"></dialog>
<div id="chapters"><div id="lessons"><article id="chapter1"><h2 tabindex="-1">实数与极限</h2><p class="lead">当自变量靠近一点，函数值是否趋于同一个数？</p><div class="pair"><figure><canvas data-graph="hole" role="img" aria-label="零点无定义，极限为 1"></canvas><figcaption>$\sin x/x$<small>零点无定义，极限为 1</small></figcaption></figure><figure><canvas data-graph="jump" role="img" aria-label="左右极限不同"></canvas><figcaption>$\operatorname{sgn}x$<small>左右极限不同</small></figcaption></figure></div><h3>函数极限的定义</h3>
<div class="theorem">$ \lim_{x\to x_0}f(x)=A$</div>
<p>设 $x_0$ 是定义域的聚点。对任意 $\varepsilon>0$，存在 $\delta>0$，使定义域内的 $x$ 满足</p>
$ 0<\lvert x-x_0\rvert<\delta\ \Longrightarrow\ \lvert f(x)-A\rvert<\varepsilon.$
<div class="tab"><table><tr><th>极限</th><th>自变量的范围</th><th>误差要求</th></tr>
<tr><td>$x_n\to A$</td><td>$n>N$</td><td>$\lvert x_n-A\rvert<\varepsilon$</td></tr>
<tr><td>$x\to x_0$</td><td>$0<\lvert x-x_0\rvert<\delta$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr>
<tr><td>$x\to+\infty$</td><td>$x>X$</td><td>$\lvert f(x)-A\rvert<\varepsilon$</td></tr></table></div>
<h3 id="monotone">单调有界准则</h3>
<p>数列 $x_n=1-1/n$ 逐项递增，始终小于 $1$。从第几项起，它与 $1$ 的距离一直小于 $\varepsilon$？</p>
$ \lvert x_n-1\rvert=\frac1n<\varepsilon\quad\Longleftrightarrow\quad n>\frac1\varepsilon $
<figure class="insight">
 <canvas role="img" data-graph="sequence" aria-label="橙点表示与 1 的距离小于允许误差的项"></canvas>
 <label>允许误差<input aria-label="允许误差 ε" type="range" min="0.06" max="0.4" step="0.01" value="0.18"><output></output></label>
 <figcaption id="seq-note" aria-live="polite"></figcaption>
</figure>
<p><strong>单调有界数列必收敛。</strong>递增有上界的数列趋于它的上确界，递减有下界的数列趋于它的下确界。</p>
<p>以递增数列为例。设上确界为 $A$。任给 $\varepsilon>0$，$A-\varepsilon$ 都小于最小的上界 $A$，因此必有一项 $x_N>A-\varepsilon$。由单调性，后面各项都满足</p>
$ A-\varepsilon<x_N\le x_n\le A\quad(n>N).$
<p class="contrast"><b>对照</b>$(-1)^n$ 有界，但奇、偶子列的极限不同，数列发散。</p>
<section class="limits" id="limits"><h3>两个重要极限</h3>
<div class="limit-row">
<h4>正弦极限</h4>
$ \lim_{x\to0}\frac{\sin x}{x}=1 $
<p>在单位圆上，取 $\angle AOB=x$（弧度），其中 $0<x<\pi/2$。从 $B$ 向 $OA$ 作垂线，垂足为 $H$。过 $A$ 的切线与射线 $OB$ 交于 $T$。</p>
<figure class="insight">
 <canvas role="img" data-graph="sector" aria-label="单位圆中，垂线段 BH 长为 sin x，弧 AB 长为 x，切线段 AT 长为 tan x。"></canvas>
 <figcaption>半径为 $1$，所以圆心角的弧度数 $x$ 恰好等于弧 $AB$ 的长度。</figcaption>
</figure>
<p><strong>用面积比较三段长度。</strong>三角形 $OAB$ 在扇形之内，扇形又在三角形 $OAT$ 之内。两个三角形的底都是 $OA=1$，高分别是 $BH$ 和 $AT$。比较三者的面积，得到</p>
$ \frac12\sin x<\frac12 x<\frac12\tan x. $
<p>约去 $\tfrac12$，再用 $\tan x=\sin x/\cos x$ 整理，得</p>
$ \cos x<\frac{\sin x}{x}<1. $
<p>当 $x\to0^+$ 时，两端都趋于 $1$。由夹逼准则，右极限为 $1$。又因 $\sin x/x$ 是偶函数，左极限也为 $1$。</p>
</div>
<div class="limit-row" id="expLimit">
<h4>指数极限</h4>
$ \lim_{x\to+\infty}\left(1+\frac1x\right)^x=e $
<p><strong>复利增长</strong>本金 1 元，名义年利率为 100%。一年等分为 $n$ 期，每期按 $1/n$ 计息，利息并入本金。年末本息为 $(1+1/n)^n$ 元。</p>
<figure class="insight"><canvas role="img" data-graph="growth" aria-label="计息次数增多时，年末本息趋近自然常数"></canvas><label>计息次数<input type="range" min="1" max="50" step="1" value="6"><output></output></label><figcaption>横轴为计息次数。每期的增长变小，全年本息逐渐接近 $e$。</figcaption></figure><table class="rates"><tr><th>计息方式</th><td>每年</td><td>每半年</td><td>每月</td><td>连续</td></tr><tr><th>本息约值</th><td>2</td><td>2.25</td><td>2.6130</td><td>2.7183</td></tr></table>
<p><strong>用泰勒展开回看</strong>取对数，连乘变成求和。令 $y=(1+1/x)^x$，由对数的泰勒展开，</p>
$ \begin{aligned}\ln y&=x\ln\left(1+\frac1x\right)\\[5pt]&=1-\frac1{2x}+o\left(\frac1x\right)\longrightarrow 1.\end{aligned} $
<p>因此 $y=e^{\ln y}\to e$。同理，当 $u\to0$ 时，$\ln(1+u)/u\to1$，故 $(1+u)^{1/u}\to e$。</p>
</div></section></article>
<article id="chapter2"><h2 tabindex="-1">连续与间断</h2><p class="lead">极限决定附近的趋势，连续性要求函数值也与它一致。</p><div class="pair"><figure><canvas data-graph="hole" role="img" aria-label="正弦与自变量之比在零点的极限是 1"></canvas><figcaption>可去间断点<small>补上 $f(0)=1$ 即连续</small></figcaption></figure><figure><canvas data-graph="step" role="img" aria-label="符号函数在零点发生跳跃"></canvas><figcaption>跳跃间断点<small>左极限 $-1$，右极限 $1$</small></figcaption></figure><figure><canvas data-graph="infinite" role="img" aria-label="双曲线在零点左侧趋于负无穷，右侧趋于正无穷"></canvas><figcaption>无穷间断点<small>$1/x$ 在零点附近无界</small></figcaption></figure><figure><canvas data-graph="oscillate" role="img" aria-label="越靠近零，函数在负一和一之间振荡越快"></canvas><figcaption>振荡间断点<small>$\sin(1/x)$ 有界却无极限</small></figcaption></figure></div><div class="theorem">$ \lim_{x\to x_0}f(x)=f(x_0)$</div><p>在内点，左右极限都应等于 $f(x_0)$。闭区间的左端点看右极限，右端点看左极限。等价地，令 $\Delta y=f(x_0+\Delta x)-f(x_0)$，则 $\lim_{\Delta x\to0}\Delta y=0$。</p><div class="tab"><table><tr><th>间断类型</th><th>极限特征</th><th>在 $x=0$ 处的例子</th></tr><tr><td>可去</td><td>两侧同一有限值，点值缺失或不符</td><td>$\sin x/x$</td></tr><tr><td>跳跃</td><td>两侧有限但不同</td><td>$\operatorname{sgn}x$</td></tr><tr><td>无穷</td><td>至少一侧趋于无穷</td><td>$1/x$</td></tr><tr><td>振荡</td><td>持续振荡，无极限</td><td>$\sin(1/x)$</td></tr></table></div><h3 id="closedInterval">闭区间上连续函数的性质</h3>
<p>设 $f(x)$ 在闭区间 $[a,b]$ 上连续，$a<b$。</p>
<figure class="insight"><canvas role="img" data-graph="range" aria-label="连续曲线的最高点与最低点夹住全部函数值，水平线与曲线相交"></canvas><label>水平线高度<input type="range" min="-1" max="1" step="0.01" value="0"><output></output></label><figcaption>上下两条虚线标出最值。水平线在它们之间移动时总能碰到曲线，取 $C=0$ 就找到零点。</figcaption></figure><div class="tab interval-table"><table class="properties"><tr><th>定理</th><th>结论</th></tr>
<tr><td>有界性定理</td><td>存在 $K>0$，使任意 $x\in[a,b]$ 都满足 $\lvert f(x)\rvert\le K$。</td></tr>
<tr><td>最值定理</td><td>存在 $x_1,x_2\in[a,b]$，使得对一切 $x\in[a,b]$，<br>$f(x_1)\le f(x)\le f(x_2)$。</td></tr>
<tr><td>介值定理</td><td>若 $C$ 严格介于 $f(a)$ 与 $f(b)$ 之间，则存在 $\xi\in(a,b)$，使 $f(\xi)=C$。</td></tr>
<tr><td>零点定理</td><td>若 $f(a)f(b)<0$，则存在 $\xi\in(a,b)$，使 $f(\xi)=0$。</td></tr></table></div>
<div class="interval-notes">
<section><h4>最值定理的思路</h4>
<p>由有界性，函数值有上确界。取一列点，使函数值趋于这个上确界。闭区间内的点列必有收敛到区间内某点的子列，由连续性，函数在该点取得最大值。最小值同理。</p></section>
<section><h4>介值定理与零点定理</h4>
<p>对 $f(x)-C$ 应用零点定理，就得到介值定理。反过来，若两端函数值异号，在介值定理中取 $C=0$ 即可。</p></section>
<div class="contrast">
<p><b>去掉闭区间条件</b>$f(x)=x$ 在 $(0,1)$ 上连续，却取不到最大值和最小值。</p>
<p><b>去掉连续性</b>令 $x<0$ 时 $f(x)=-1$，$x\ge 0$ 时 $f(x)=1$。在 $[-1,1]$ 上，两端函数值异号，区间内却没有零点。</p>
</div></div>
<h3>复合函数的极限</h3>
<p>若内函数趋于 $u_0$，外函数在 $u_0$ 处连续，就能直接代入。若只知道外函数在 $u_0$ 处的去心极限，还可通过验证内函数在足够小的去心邻域内避开 $u_0$ 来应用复合函数极限定理。</p></article>
<article id="chapter3"><h2 tabindex="-1">导数与微分</h2><p class="lead">把曲线放大到一点附近，能否用一条直线代替它？</p><div class="pair"><figure><canvas data-graph="tangent" role="img" aria-label="在 1 处斜率为 2"></canvas><figcaption>$y=x^2$<small>在 1 处斜率为 2</small></figcaption></figure><figure><canvas data-graph="corner" role="img" aria-label="在 0 处左右斜率不同"></canvas><figcaption>$y=\lvert x\rvert$<small>在 0 处左右斜率不同</small></figcaption></figure></div><div class="theorem">$ \begin{aligned} f'(x_0)&=\lim_{\Delta x\to0}\frac{\Delta y}{\Delta x}\\[7pt]&=\lim_{\Delta x\to0}\frac{f(x_0+\Delta x)-f(x_0)}{\Delta x}.\end{aligned}$</div>
<p>若存在与 $\Delta x$ 无关的常数 $A$，使得</p>
$ \Delta y=A\,\Delta x+o(\Delta x),$
<p>则称函数在 $x_0$ 处可微。两边除以 $\Delta x$ 再取极限，得 $A=f'(x_0)$。反过来，由导数定义也能得到上式。</p>
$ \mathrm{d}y=f'(x_0)\,\mathrm{d}x,\qquad\mathrm{d}x=\Delta x.$
$ \text{可微}\iff\text{可导}\implies\text{连续}$
<h3>一条切线，两个增量</h3><p>取 $y=x^2$，$x_0=1$。</p>
<figure class="delta-figure">
<div class="delta-frame"><canvas data-graph="increment" role="img" aria-label="抛物线在 M 点的切线经过 P，曲线上对应点 N 比 P 高，差值为横向增量的平方"></canvas>
<span class="" style="left:4.33%;top:89.57%">$O$</span>
<span class="" style="left:95.50%;top:90.11%">$x$</span>
<span class="" style="left:4.33%;top:7.49%">$y$</span>
<span class="" style="left:35.33%;top:91.98%">$x_0$</span>
<span class="" style="left:63.67%;top:91.98%">$x_0+\Delta x$</span>
<span class="" style="left:33.33%;top:64.71%">$M$</span>
<span class="" style="left:60.00%;top:39.04%">$P$</span>
<span class="" style="left:60.17%;top:24.06%">$N$</span>
<span class="" style="left:49.17%;top:75.13%">$\Delta x$</span>
<span class="differential" style="left:75.50%;top:55.61%">$\mathrm{d}y$</span>
<span class="rise" style="left:87.17%;top:51.34%">$\Delta y$</span>
<span style="left:92.25%;top:33.56%">$o(\Delta x)$</span>
<span class="rise" style="left:20.17%;top:70.05%">$y=x^2$</span>
</div>
<figcaption>从 $M$ 出发，曲线上升 $\Delta y$，切线上升 $\mathrm{d}y$。<wbr><span style="white-space:nowrap">两者相差 $PN=(\Delta x)^2$。</span></figcaption>
</figure>
$ \Delta y=(1+\Delta x)^2-1=\underbrace{2\,\Delta x}_{\mathrm{d}y}+\underbrace{(\Delta x)^2}_{\text{误差}}.$
<p>横向增量减半，切线增量减半，误差缩小为四分之一。</p><h3>求导公式从哪里来</h3><figure class="insight"><canvas role="img" data-graph="product" aria-label="矩形的两条边各增加一小段，新增面积分成两条窄带和一个角块"></canvas><figcaption>两条窄带的面积是 $v\,\Delta u$ 和 $u\,\Delta v$。若两边的增量都减半，角上的 $\Delta u\,\Delta v$ 就缩到四分之一。</figcaption></figure><div class="tab"><table><tr><th>结构</th><th>公式</th><th>关键一步</th></tr><tr><td>乘积</td><td>$(uv)'=u'v+uv'$</td><td>舍去二阶小量 $\Delta u\,\Delta v$</td></tr><tr><td>复合</td><td>$(f\circ g)'=f'(g)g'$</td><td>外层导数在 $g(x)$ 处取值，再乘以内层导数</td></tr><tr><td>反函数</td><td>$(f^{-1})'(f(x))=1/f'(x)$</td><td>对恒等式求导，要求局部可逆且 $f'\ne0$</td></tr><tr><td>参数</td><td>$\frac{\mathrm{d}y}{\mathrm{d}x}=y'(t)/x'(t)$</td><td>两变化率相除，$x'(t)\ne0$</td></tr></table></div>
<h3 id="chain-rule">链式法则</h3>
<p>设 $u=g(x)$ 在 $x$ 处可导，$y=f(u)$ 在 $u=g(x)$ 处可导。自变量先从 $x$ 变到 $x+\Delta x$，引起 $u$ 的变化，再引起 $y$ 的变化。</p>
$ \frac{\mathrm dy}{\mathrm dx}=\frac{\mathrm dy}{\mathrm du}\,\frac{\mathrm du}{\mathrm dx}=f'(g(x))\,g'(x) $
<p>例如，求 $y=\sin(x^2)$ 的导数。令 $u=x^2$，则 $\mathrm du=2x\,\mathrm dx$。把这个微分代入 $\mathrm dy=\cos u\,\mathrm du$，得到</p>
$ \mathrm dy=\cos(x^2)\cdot 2x\,\mathrm dx. $
<p>这里的 $2x$ 说明内层函数变化得多快。若漏了它，算出的只是正弦函数对 $u$ 的导数。</p>
<a class="jump" href="#substitution">反过来看换元法 @arrow-up-right@</a>
<h3>从重要极限到求导公式</h3><p>对正弦函数，用和角公式拆开差商。</p>
$ \begin{aligned}&\frac{\sin(x+\Delta x)-\sin x}{\Delta x}\\[4pt]&=\cos x\,\frac{\sin\Delta x}{\Delta x}\\[4pt]&\quad+\sin x\,\frac{\cos\Delta x-1}{\Delta x}.\end{aligned}$
<p>当 $\Delta x\to0$ 时，两个比值分别趋于 1 和 0，故 $(\sin x)'=\cos x$。</p>
<p>对 $y=\ln x$，固定 $x>0$，令 $u=\Delta x/x$。对第二重要极限的双侧形式 $(1+u)^{1/u}\to e$ 取自然对数得 $\ln(1+u)/u\to1$，因此</p>
$ \frac{\ln(x+\Delta x)-\ln x}{\Delta x}=\frac1x\frac{\ln(1+u)}u\to\frac1x.$
<p class="contrast"><b>对照</b>隐函数 $x^2+y^2=1$ 给出 $2x+2yy'=0$。只有 $y\ne0$ 才能写 $y'=-x/y$。左右端点的切线竖直。</p></article>
<article id="chapter4"><h2 tabindex="-1">微分中值定理</h2><p class="lead">一段区间上的平均变化率，能否在某一点真正达到？</p><p>设 $a<b$，所用函数在 $[a,b]$ 上连续，在 $(a,b)$ 内可导。图中虚线为弦，橙线为与弦平行的切线。</p>
<div class="pair"><figure><canvas data-graph="rolle" role="img" aria-label="两端等高，原点切线水平"></canvas><figcaption>罗尔定理<small>$x^2$ 在 $[-1,1]$ 上</small></figcaption></figure><figure><canvas data-graph="secant" role="img" aria-label="两端连线的斜率与横坐标为一处的切线斜率相同"></canvas><figcaption>拉格朗日中值定理<small>$x^2$ 在 $[0,2]$ 上</small></figcaption></figure></div>
<p>同一条抛物线，左图两端等高，$f'(0)=0$。右图弦的斜率为 2，恰好等于 $f'(1)$。</p>
<div class="theorem">$ f'(\xi)=\frac{f(b)-f(a)}{b-a},\qquad a<\xi<b.$</div>
<p class="contrast"><b>反例</b>$y=|x|$ 在 $[-1,1]$ 上两端等高，但在原点不可导，其余各点的斜率为 $\pm1$，没有水平切线。</p>
<h3 id="cauchy">柯西中值定理</h3>
<p>让两个坐标都随参数 $t$ 变化，记 $P(t)=(g(t),f(t))$。若 $g'(t)\ne0$，则存在 $\xi\in(a,b)$，使</p>
<div class="theorem">$ \underbrace{\frac{f(b)-f(a)}{g(b)-g(a)}}_{\text{弦的斜率}}=\underbrace{\frac{f'(\xi)}{g'(\xi)}}_{\text{切线的斜率}}.$</div>
<p>取 $x=g(t)=t^2$，$y=f(t)=t^3$，$1\le t\le b$。端点为 $A=P(1)$、$B=P(b)$，切点为 $M=P(\xi)$。</p>
<figure class="parametric">
<canvas data-graph="cauchy" role="img" aria-label="参数曲线在 M 处的切线平行于弦 AB"></canvas>
<label>参数上限 $b$<input id="cb" type="range" min="2" max="3" value="2.5" step="0.01"><output for="cb" id="cb-value"></output></label>
<figcaption><span>$\xi\approx$ <span id="ct"></span></span><span>$g(\xi)\approx$ <span id="cx"></span></span><span>共同斜率 $\approx$ <span id="cs"></span></span></figcaption>
</figure>
<p>切点的横坐标是 $\xi^2$。由 $\mathrm{d}y/\mathrm{d}x=3t^2/(2t)$，得到</p>
$ \frac{b^3-1}{b^2-1}=\frac{3\xi}{2}.$
<p>令 $g(t)=t$，柯西定理就化为拉格朗日定理。再令 $f(a)=f(b)$，便得到罗尔定理。</p>
<h3>三个定理的证明思路</h3><p>记 $\Delta f=f(b)-f(a)$，$\Delta g$ 同理。下表中 $\xi\in(a,b)$。</p><div class="tab"><table><tr><th>定理</th><th>结论</th><th>证明的关键</th></tr><tr><td>罗尔</td><td>$\Delta f=0\Rightarrow f'(\xi)=0$</td><td>两端等高，若函数不恒定，至少一个最值在内部取得。常值函数的导数处处为零</td></tr><tr><td>拉格朗日</td><td>$\Delta f=f'(\xi)(b-a)$</td><td>减去割线，使两端等高</td></tr><tr><td>柯西</td><td>$\Delta g\,f'(\xi)=\Delta f\,g'(\xi)$</td><td>对 $\Delta g\,f-\Delta f\,g$ 用罗尔定理</td></tr></table></div><h3>导数怎样控制整体形状</h3>$ f(v)-f(u)=f'(\xi)(v-u),\quad u<v.$<p>若 $f'>0$，函数严格递增。若 $f'=0$ 在整个区间成立，函数恒定。对 $f'$ 再用一次，$f''>0$ 就意味着切线斜率递增。</p><p class="contrast"><b>对照</b>同样有 $f'(0)=0$，$x^2$ 在零点取极小值，$x^3$ 却穿过原点继续上升。仅凭 $f'(0)=0$ 不能断定有极值。若导数在该点左侧为负、右侧为正，函数先减后增，就能断定这里是极小值点。</p><h3 id="lhopital">洛必达法则</h3><figure class="insight"><canvas role="img" data-graph="hospital" aria-label="过原点的弦趋于切线，函数比趋于导数比"></canvas><label>右端点<input type="range" min="0.05" max="3" step="0.05" value="2.5"><output></output></label><figcaption>取 $g(x)=x$、$f(x)=\ln(1+x)$。弦斜率 $\ln(1+x)/x$ 等于某点的切线斜率 $1/(1+\xi)$。当 $x\to0^+$，两者都趋于 $1$。</figcaption></figure><p>在 $0/0$ 或 $\infty/\infty$ 型下，若两函数在相应去心邻域可导、$g'\ne0$，且导数比有极限（可为无穷），则</p>$ \lim_{x\to x_0}\frac{f(x)}{g(x)}=\lim_{x\to x_0}\frac{f'(x)}{g'(x)}.$<p>有限点的 $0/0$ 型最直观。令 $f(x_0)=g(x_0)=0$，对两函数用柯西中值定理，函数值之比就等于中间点的导数比。</p></article>
<article id="chapter5"><h2 tabindex="-1">泰勒展开</h2><p class="lead">切线匹配函数值与一阶导数。实线为原曲线，虚线为在零点展开的泰勒多项式。</p><div class="pair"><figure><canvas data-graph="sin" role="img" aria-label="正弦是奇函数"></canvas><figcaption>$\sin x$ 与 $x-x^3/6$<small>正弦是奇函数</small></figcaption></figure><figure><canvas data-graph="cos" role="img" aria-label="余弦是偶函数"></canvas><figcaption>$\cos x$ 与 $1-x^2/2$<small>余弦是偶函数</small></figcaption></figure></div><div class="theorem">$ P_n(x)=\sum_{k=0}^n\frac{f^{(k)}(x_0)}{k!}(x-x_0)^k$</div><p>$(x-x_0)^k$ 在 $x_0$ 处的第 $k$ 阶导数是 $k!$。要使 $P_n^{(k)}(x_0)=f^{(k)}(x_0)$，系数只能取上式的值。</p><h3>两种余项，各回答一个问题</h3><div class="tab"><table><tr><th>问题</th><th>条件与结论</th></tr><tr><td>求极限，哪一项主导？</td><td>在 $x_0$ 处 $n$ 阶可导时，$R_n=o((x-x_0)^n)$</td></tr><tr><td>近似值，误差有多大？</td><td>在以两点为端点的闭区间上有连续的 $n+1$ 阶导数，用下式估计</td></tr></table></div>$ R_n=f(x)-P_n(x)=\frac{f^{(n+1)}(\xi)}{(n+1)!}(x-x_0)^{n+1}$<p>对 $x\ne x_0$，补一项 $K(t-x_0)^{n+1}$ 使多项式在 $x$ 处也吻合。对误差函数反复用罗尔定理，在 $x_0$ 与 $x$ 之间得到第 $n+1$ 阶导数为零的点 $\xi$。取 $n=0$ 就是拉格朗日中值定理。</p><h3>等价无穷小只看首个非零项</h3><div class="tab"><table><tr><th>当 $x\to0$</th><th>等价主项</th></tr><tr><td>$\sin x,\ \tan x,\ e^x-1,\ \ln(1+x)$</td><td>$x$</td></tr><tr><td>$1-\cos x$</td><td>$x^2/2$</td></tr><tr><td>$x-\sin x$</td><td>$x^3/6$</td></tr></table></div><p class="contrast"><b>对照</b>乘除可用等价量替换。若把 $x-\sin x$ 里的正弦直接换成 $x$，就丢掉了真正决定极限的三次项。</p><p><strong>为什么符号交替　</strong>正弦与余弦都满足 $y''=-y$。因此 $c_{k+2}=-c_k/[(k+1)(k+2)]$，由初值和斜率就能推得全部系数。</p></article>
<article id="chapter6"><h2 tabindex="-1">原函数与不定积分</h2><p class="lead">已知变化率，还缺什么才能确定整条曲线？</p><div class="pair"><figure><canvas data-graph="family" role="img" aria-label="高度不同，斜率相同"></canvas><figcaption>$x^2+C$<small>高度不同，斜率相同</small></figcaption></figure><figure><canvas data-graph="linear" role="img" aria-label="求导后常数消失"></canvas><figcaption>$2x$<small>求导后常数消失</small></figcaption></figure></div><div class="theorem">$ F'=f\quad\Longrightarrow\quad\int f(x)\,\mathrm{d}x=F(x)+C$</div><p>在同一区间上，若 $G'=F'$，则 $(G-F)'=0$。由拉格朗日中值定理，$G-F$ 恒为常数。</p><p class="contrast"><b>对照</b>区间条件不能漏。$1/x$ 在正、负半轴上的原函数分别是 $\ln|x|+C_1$ 与 $\ln|x|+C_2$，两个常数可以不同。</p><h3>把求导法则反过来读</h3><div class="tab"><table><tr><th>求导</th><th>积分</th><th>认出什么</th></tr><tr><td>链式法则</td><td>换元法</td><td>复合函数与内层导数</td></tr><tr><td>乘积法则</td><td>分部积分</td><td>一个因子求导后更简单</td></tr></table></div><p>设 $F'=f$，$g$ 可导。由 $(F\circ g)'=f(g)g'$ 得</p>$ \int f(g(x))g'(x)\,\mathrm{d}x=F(g(x))+C.$<p>对连续可导的 $u,v$，将 $\mathrm{d}(uv)=u\,\mathrm{d}v+v\,\mathrm{d}u$ 积分移项得</p>$ \int u\,\mathrm{d}v=uv-\int v\,\mathrm{d}u.$<h3>只差一个指数，方法为什么不同</h3>$ \begin{aligned}\int x e^{x^2}\,\mathrm{d}x&=\tfrac12 e^{x^2}+C,\\[5pt]\int x e^x\,\mathrm{d}x&=xe^x-\int e^x\,\mathrm{d}x\\&=(x-1)e^x+C.\end{aligned}$<p>前者有 $\mathrm{d}(x^2)=2x\,\mathrm{d}x$，后者把 $x$ 求导变成 1。两式都可以求导验算。</p></article>
<article id="chapter7"><h2 tabindex="-1">定积分与平均值</h2><p class="lead">在 $[-1,1]$ 上对照速度与速率。横轴下方的面积在位移中取负，在路程中取正。</p><div class="pair"><figure><canvas data-graph="signed" role="img" aria-label="正负抵消，位移为零"></canvas><figcaption>$v(t)=t$<small>正负抵消，位移为零</small></figcaption></figure><figure><canvas data-graph="absolute" role="img" aria-label="两块相加，路程为 1"></canvas><figcaption>$\lvert v(t)\rvert$<small>两块相加，路程为 1</small></figcaption></figure></div><div class="theorem">$ \int_a^b f(x)\,\mathrm{d}x=\lim_{\lambda\to0}\sum_{i=1}^n f(\xi_i)\,\Delta x_i$</div><p>在 $[a,b]$ 上分割，每段任取 $\xi_i$。最大段长 $\lambda=\max_i\Delta x_i$ 趋于零时，所有分割和取样若都给出同一个有限极限，函数就可积。</p><p class="contrast"><b>对照</b>只让 $n$ 增大，可能始终有半个区间没有细分。等分时可直接用 $\lambda=(b-a)/n$。</p><h3>平均高度一定能取到吗</h3><figure class="insight"><canvas role="img" data-graph="average" aria-label="抛物线下的面积等于同底矩形的面积"></canvas><label>右端点<input type="range" min="1" max="3" step="0.05" value="2.7"><output></output></label><figcaption>$f(t)=t^2$ 在 $[0,b]$ 上的平均高度为 $b^2/3$。水平线上下两块有色区域面积相等，交点满足 $\xi=b/\sqrt3$。</figcaption></figure><div class="theorem">$ \int_a^b f(x)\,\mathrm dx=f(\xi)(b-a)$</div><p>若 $f$ 在 $[a,b]$ 连续，$a<b$，将 $m\le f\le M$ 积分后除以区间长度，得到</p>$ m\le\frac1{b-a}\int_a^b f(x)\,\mathrm{d}x\le M.$<p>由介值定理，某个 $\xi\in[a,b]$ 处的函数值就是平均高度。连续性在这里很重要。例如在 $[0,1]$ 上，令 $x<1/2$ 时函数值为 $0$，其余各点为 $1$。平均值是 $1/2$，却没有一点取到这个值。</p><div class="tab"><table><tr><th>累积对象</th><th>积分</th><th>含义</th></tr><tr><td>速度</td><td>$\int_a^b v(t)\,\mathrm{d}t$</td><td>位移</td></tr><tr><td>速率</td><td>$\int_a^b \lvert v(t)\rvert\,\mathrm{d}t$</td><td>路程</td></tr><tr><td>竖直距离</td><td>$\int_a^b \lvert f-g\rvert\,\mathrm{d}x$</td><td>曲线间面积</td></tr></table></div><p><strong>区间与对称性　</strong>区间可加性来自分段求和，保序性来自逐项比较。对称区间上，奇函数的积分为零，偶函数的积分为右半段的两倍，前提是函数可积。</p><p><strong>反常积分的两个端点　</strong>先截断再取极限。对 $x^{-p}$，在 $[1,+\infty)$ 上积分收敛当且仅当 $p>1$，在 $(0,1]$ 上则要求 $p<1$。分界 $p=1$ 对应对数发散。</p></article>
<article id="chapter8"><h2 tabindex="-1">微积分基本定理</h2><p class="lead">对位置函数求导，就得到瞬时速度，把速度对时间积分，就得到终点与起点的位置之差。</p><div class="pair"><figure><canvas data-graph="secant" role="img" aria-label="割线斜率为 2"></canvas><figcaption>位置 $s(t)=t^2$<small>割线斜率为 2</small></figcaption></figure><figure><canvas data-graph="mean" role="img" aria-label="等面积矩形的高度为 2"></canvas><figcaption>速度 $v(t)=2t$<small>等面积矩形的高度为 2</small></figcaption></figure></div><p>在 $[0,2]$ 上，位置的平均变化率与速度的平均值相同。在 $t=1$ 时，瞬时速度也等于 2。一般地，若 $s$ 连续可导且 $a<b$，则</p><div class="theorem">$ \frac{s(b)-s(a)}{b-a}=\frac1{b-a}\int_a^b s'(t)\,\mathrm{d}t$</div><h3>从累积量得到变化率</h3><figure class="insight"><canvas role="img" data-graph="strip" aria-label="区间缩小时新增面积的平均高度趋向左端点的函数值"></canvas><label>增量 Δx<input type="range" min="0.01" max="1" step="0.01" value="0.65"><output></output></label><figcaption>取 $f(t)=t^2$，固定 $x=1$。橙色窄条的面积除以宽度，得到平均高度。宽度趋于零时，平均高度趋于 $f(1)=1$。</figcaption></figure><p>设 $f$ 在 $[a,b]$ 上连续，令 $\Phi(x)=\int_a^x f(t)\,\mathrm{d}t$。在内点 $x$ 处，取充分小的非零增量 $\Delta x$。由积分中值定理，</p>
$ \begin{aligned}\frac{\Phi(x+\Delta x)-\Phi(x)}{\Delta x}&=\frac1{\Delta x}\int_x^{x+\Delta x}f(t)\,\mathrm{d}t\\[5pt]&=f(\xi).\end{aligned}$
<p>$\xi$ 在 $x$ 与 $x+\Delta x$ 之间。当 $\Delta x\to0$ 时，$\xi\to x$。由连续性得 $\Phi'(x)=f(x)$，端点取单侧导数。</p>
<h3>为什么只要算两个端点的函数值？</h3><p>设 $F'=f$。因为 $\Phi$ 和 $F$ 的导数相同，两者只差一个常数。由 $\Phi(a)=0$ 可知 $\Phi(x)=F(x)-F(a)$。令 $x=b$，就得到</p><div class="theorem">$ \int_a^b f(t)\,\mathrm{d}t=F(b)-F(a)$</div><p><strong>从分段求和再证一次　</strong>对每个小区间用拉格朗日定理，$F(x_i)-F(x_{i-1})=f(\xi_i)\Delta x_i$。左边相加只剩端点差，右边是黎曼和。令分割细度趋于零即得同一公式。</p><h3>两个方向只差一个初值</h3><div class="tab"><table><tr><th>先后次序</th><th>结果</th></tr><tr><td>连续函数先积分再求导</td><td>$\frac{\mathrm{d}}{\mathrm{d}x}\int_a^x f(t)\,\mathrm{d}t=f(x)$</td></tr><tr><td>连续可导函数先求导再积分</td><td>$\int_a^x F'(t)\,\mathrm{d}t=F(x)-F(a)$</td></tr></table></div><p>只知道速度可以确定位置的变化。再给一个初始位置，才能恢复整条位置曲线。</p></article>
</div><div id="reference" hidden><!--reference--></div></div></section>
<!--story-->
<template id="catalog"><div class="bar"><strong>基础知识</strong><button title="关闭目录" aria-label="关闭目录">@x@</button></div><small>共同基础</small><button data-i="0"><i>01</i>实数与极限</button><button data-i="1"><i>02</i>连续与间断</button><small>微分学</small><button data-i="2"><i>03</i>导数与微分</button><button data-i="3"><i>04</i>微分中值定理</button><button data-i="4"><i>05</i>泰勒展开</button><small>积分学</small><button data-i="5"><i>06</i>原函数与不定积分</button><button data-i="6"><i>07</i>定积分与平均值</button><small>微分与积分的联系</small><button data-i="7"><i>08</i>微积分基本定理</button></template>
<footer><span>一元微积分</span><button type="button" id="feedback-open" aria-haspopup="dialog" aria-controls="feedback">@message-square@ 学习反馈</button><a id="back-top" href="#top">回到顶部 @arrow-up@</a></footer></main>
<dialog id="feedback" aria-labelledby="feedback-title">
<div class="bar"><h2 id="feedback-title">学习反馈</h2><button type="button" aria-label="关闭反馈" id="feedback-close">@x@</button></div>
<a id="issue-link" href="https://github.com/Spring-1211/calculus-notes/issues/new?template=feedback.yml" target="_blank" rel="noopener noreferrer">在 GitHub 填写反馈 @arrow-up-right@</a>
<p>登录后可公开提交，查看老师的回复。</p>
<form id="feedback-copy">
<h3>直接发给老师</h3>
<p>无需账号。写好后分享，或复制到聊天窗口发送。</p>
<label for="feedback-section">所在板块</label>
<select id="feedback-section"><option>观其大略</option><option>五个模块</option><option>基础知识</option><option>常见公式</option><option>一个故事</option><option>整个网站</option></select>
<label for="feedback-text">具体位置和问题</label>
<textarea id="feedback-text" rows="4" required placeholder="例如，泰勒展开里，为什么正弦函数只有奇次项？"></textarea>
<div class="feedback-actions"><button id="feedback-share" type="button" hidden>@share-2@ 分享</button><button type="submit">@copy@ 复制反馈</button></div>
<p role="status" id="feedback-status"></p>
<textarea id="feedback-manual" readonly hidden rows="3" aria-label="完整反馈内容"></textarea>
</form></dialog>
<template id="glyphs"><span>$x$</span><span>$y$</span><span>$O$</span><span>$a$</span><span>$b$</span><span>$x_0$</span><span>$f(x)$</span><span>$F(x)$</span><span>$C$</span><span>$n$</span><span>$\Delta x$</span><span>$f(x_0)$</span><span>$S_n$</span><span>$I$</span><span>$\Phi(b)$</span><span>$\Phi'(b)=f(b)$</span><span>$F(x)+C$</span><span>$\approx$</span><span>$=$</span><span>$\Delta y$</span></template><script>/*js*/</script></html>
