<article id="series"><h2>常见泰勒展开</h2>
<p class="lead">在一点附近，先用常数定高度，再用一次项定斜率。每多匹配一阶导数，就多确定一个系数。</p>
<div class="theorem">$ f(x)=\sum_{k=0}^{n}\frac{f^{(k)}(0)}{k!}x^k+o(x^n)$</div>
<figure class="insight"><canvas role="img" data-graph="order" aria-label="绿色正弦曲线与橙色泰勒多项式在原点附近贴合"></canvas><label>阶数<input type="range" min="1" max="9" step="2" value="3"><output></output></label><figcaption>绿色实线是 $\sin x$，橙色虚线是 $P_n(x)$。正弦是奇函数，零点处的偶次项系数全为零。比较各阶多项式在 $x=2$ 处的绝对误差。</figcaption></figure><p>设 $f$ 在零点 $n$ 阶可导。以下各式均取 $x\to0$，三角函数的自变量用弧度。</p>
<h3>三角函数与反三角函数</h3>
<div class="tab"><table class="expansions">
<thead><tr><th scope="col">函数</th><th></th><th scope="col">泰勒多项式</th><th></th><th scope="col">余项</th></tr></thead>
<tbody>
<tr><td>$\displaystyle \sin x$</td><td>$=$</td><td>$\displaystyle x-\frac{x^3}{3!}+\frac{x^5}{5!}$<wbr>$\displaystyle {}-\frac{x^7}{7!}+\frac{x^9}{9!}$</td><td>$+$</td><td>$o(x^9)$</td></tr>
<tr><td>$\displaystyle \cos x$</td><td>$=$</td><td>$\displaystyle 1-\frac{x^2}{2!}+\frac{x^4}{4!}$<wbr>$\displaystyle {}-\frac{x^6}{6!}+\frac{x^8}{8!}$</td><td>$+$</td><td>$o(x^8)$</td></tr>
<tr><td>$\displaystyle \tan x$</td><td>$=$</td><td>$\displaystyle x+\frac{x^3}{3}+\frac{2x^5}{15}$<wbr>$\displaystyle {}+\frac{17x^7}{315}+\frac{62x^9}{2835}$</td><td>$+$</td><td>$o(x^9)$</td></tr>
<tr><td>$\displaystyle \arcsin x$</td><td>$=$</td><td>$\displaystyle x+\frac{x^3}{6}+\frac{3x^5}{40}$<wbr>$\displaystyle {}+\frac{5x^7}{112}+\frac{35x^9}{1152}$</td><td>$+$</td><td>$o(x^9)$</td></tr>
<tr><td>$\displaystyle \arctan x$</td><td>$=$</td><td>$\displaystyle x-\frac{x^3}{3}+\frac{x^5}{5}$<wbr>$\displaystyle {}-\frac{x^7}{7}+\frac{x^9}{9}$</td><td>$+$</td><td>$o(x^9)$</td></tr>
</tbody></table></div>
<h3>指数、对数与幂函数</h3>
<div class="tab"><table class="expansions">
<thead><tr><th scope="col">函数</th><th></th><th scope="col">泰勒多项式</th><th></th><th scope="col">余项</th></tr></thead>
<tbody>
<tr><td>$\displaystyle e^x$</td><td>$=$</td><td>$\displaystyle 1+x+\frac{x^2}{2!}+\frac{x^3}{3!}$<wbr>$\displaystyle {}+\frac{x^4}{4!}+\frac{x^5}{5!}+\frac{x^6}{6!}$</td><td>$+$</td><td>$o(x^6)$</td></tr>
<tr><td>$\displaystyle \ln(1+x)$</td><td>$=$</td><td>$\displaystyle x-\frac{x^2}{2}+\frac{x^3}{3}$<wbr>$\displaystyle {}-\frac{x^4}{4}+\frac{x^5}{5}-\frac{x^6}{6}$</td><td>$+$</td><td>$o(x^6)$</td></tr>
<tr><td>$\displaystyle \frac1{1+x}$</td><td>$=$</td><td>$\displaystyle 1-x+x^2-x^3$<wbr>$\displaystyle {}+x^4-x^5+x^6$</td><td>$+$</td><td>$o(x^6)$</td></tr>
<tr><td>$\displaystyle \frac1{1-x}$</td><td>$=$</td><td>$\displaystyle 1+x+x^2+x^3$<wbr>$\displaystyle {}+x^4+x^5+x^6$</td><td>$+$</td><td>$o(x^6)$</td></tr>
<tr><td>$\displaystyle (1+x)^\alpha$</td><td>$=$</td><td>$\displaystyle 1+\alpha x+\frac{\alpha(\alpha-1)}2x^2$<wbr>$\displaystyle {}+\binom{\alpha}{3}x^3+\binom{\alpha}{4}x^4+\binom{\alpha}{5}x^5$</td><td>$+$</td><td>$o(x^5)$</td></tr>
</tbody></table></div>
<p>最后一式中 $\alpha$ 为固定实数。取 $\alpha=1/2$ 就得到 $\sqrt{1+x}$ 的展开。二项式系数为</p>
$ \binom{\alpha}{k}=\frac{\alpha(\alpha-1)\cdots(\alpha-k+1)}{k!}\quad(k\ge1)$
<p>为什么两个分式的展开只差一些正负号？取 $\alpha=-1$，就有 $\binom{-1}{k}=(-1)^k$，包括六次项的系数 $\binom{-1}{6}=1$。因此 $1/(1+x)$ 的奇次项为负，偶次项为正。再把 $x$ 换成 $-x$，就得到 $1/(1-x)$ 的展开。</p>
<a class="jump" href="#chapter5">泰勒多项式与余项 @arrow-up-right@</a></article>
<article id="derivatives"><h2>常见导数表</h2><p class="lead">把 $x$ 换成 $u(x)$，外层照常求导，再乘以内层导数 $u'(x)$。</p>
<div class="theorem">$ [f(u(x))]'=f'(u(x))\,u'(x)$</div>
<p>下表取各函数的可导区间，$a>0$ 且 $a\ne1$，$\alpha$ 为实常数。</p>
<h3>常数、幂、指数与对数</h3>
<div class="tab"><table><tr><th>函数</th><th>导数</th></tr>
<tr><td>$\displaystyle C$</td><td>$\displaystyle 0$</td></tr>
<tr><td>$\displaystyle x^\alpha\quad(x>0)$</td><td>$\displaystyle \alpha x^{\alpha-1}$</td></tr>
<tr><td>$\displaystyle e^x$</td><td>$\displaystyle e^x$</td></tr>
<tr><td>$\displaystyle a^x$</td><td>$\displaystyle a^x\ln a$</td></tr>
<tr><td>$\displaystyle \ln\lvert x\rvert$</td><td>$\displaystyle \frac1x$</td></tr>
<tr><td>$\displaystyle \log_a x$</td><td>$\displaystyle \frac1{x\ln a}$</td></tr>
</table></div>
<h3>三角函数</h3>
<div class="tab"><table><tr><th>函数</th><th>导数</th></tr>
<tr><td>$\displaystyle \sin x$</td><td>$\displaystyle \cos x$</td></tr>
<tr><td>$\displaystyle \cos x$</td><td>$\displaystyle -\sin x$</td></tr>
<tr><td>$\displaystyle \tan x$</td><td>$\displaystyle \sec^2 x$</td></tr>
<tr><td>$\displaystyle \cot x$</td><td>$\displaystyle -\csc^2 x$</td></tr>
<tr><td>$\displaystyle \sec x$</td><td>$\displaystyle \sec x\tan x$</td></tr>
<tr><td>$\displaystyle \csc x$</td><td>$\displaystyle -\csc x\cot x$</td></tr>
</table></div>
<h3>反三角函数</h3>
<div class="tab"><table><tr><th>函数</th><th>导数</th></tr>
<tr><td>$\displaystyle \arcsin x$</td><td>$\displaystyle \frac1{\sqrt{1-x^2}}$</td></tr>
<tr><td>$\displaystyle \arccos x$</td><td>$\displaystyle -\frac1{\sqrt{1-x^2}}$</td></tr>
<tr><td>$\displaystyle \arctan x$</td><td>$\displaystyle \frac1{1+x^2}$</td></tr>
<tr><td>$\displaystyle \operatorname{arccot}x$</td><td>$\displaystyle -\frac1{1+x^2}$</td></tr>
</table></div>
<h3>运算法则</h3><p>设 $u,v$ 可导，$k$ 为常数。商法则要求 $v\ne0$。</p>
<div class="lookup">
$ (ku+v)'=ku'+v'$
$ (uv)'=u'v+uv'$
$ \left(\frac uv\right)'=\frac{u'v-uv'}{v^2}$
</div><a class="jump" href="#chapter3">从差商到求导法则 @arrow-up-right@</a></article>
<article id="primitives"><h2>常见不定积分表</h2>
<p class="lead">把右列求导，应当回到左列。每个公式都在被积函数连续的区间内使用，$C$ 为任意常数。</p>
<h3>幂、指数与对数</h3><p>幂函数行取 $x>0$。指数函数的底数 $a>0$ 且 $a\ne1$。</p>
<div class="tab"><table><tr><th>被积函数</th><th>不定积分</th></tr>
<tr><td>$\displaystyle x^\alpha\quad(\alpha\ne-1)$</td><td>$\displaystyle \frac{x^{\alpha+1}}{\alpha+1}$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \frac1x$</td><td>$\displaystyle \ln\lvert x\rvert$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle e^x$</td><td>$\displaystyle e^x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle a^x$</td><td>$\displaystyle \frac{a^x}{\ln a}$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \ln x$</td><td>$\displaystyle x\ln x-x$<span class="constant">$+\,C$</span></td></tr>
</table></div>
<h3>三角函数</h3>
<div class="tab"><table><tr><th>被积函数</th><th>不定积分</th></tr>
<tr><td>$\displaystyle \sin x$</td><td>$\displaystyle -\cos x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \cos x$</td><td>$\displaystyle \sin x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \tan x$</td><td>$\displaystyle -\ln\lvert\cos x\rvert$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \cot x$</td><td>$\displaystyle \ln\lvert\sin x\rvert$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \sec^2x$</td><td>$\displaystyle \tan x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \csc^2x$</td><td>$\displaystyle -\cot x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \sec x\tan x$</td><td>$\displaystyle \sec x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \csc x\cot x$</td><td>$\displaystyle -\csc x$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \sec x$</td><td>$\displaystyle \ln\lvert\sec x+\tan x\rvert$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \csc x$</td><td>$\displaystyle \ln\lvert\csc x-\cot x\rvert$<span class="constant">$+\,C$</span></td></tr>
</table></div>
<h3>二次式与根式</h3><p>这里 $a>0$。分母不能为零，分母内的根式要求被开方数为正。</p>
<div class="tab"><table><tr><th>被积函数</th><th>不定积分</th></tr>
<tr><td>$\displaystyle \frac1{a^2+x^2}$</td><td>$\displaystyle \frac1a\arctan\frac xa$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \frac1{\sqrt{a^2-x^2}}$</td><td>$\displaystyle \arcsin\frac xa$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \frac1{a^2-x^2}$</td><td>$\displaystyle \frac1{2a}\ln\left\lvert\frac{a+x}{a-x}\right\rvert$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \frac1{\sqrt{x^2+a^2}}$</td><td>$\displaystyle \ln\!\left(x+\sqrt{x^2+a^2}\right)$<span class="constant">$+\,C$</span></td></tr>
<tr><td>$\displaystyle \frac1{\sqrt{x^2-a^2}}$</td><td>$\displaystyle \ln\!\left\lvert x+\sqrt{x^2-a^2}\right\rvert$<span class="constant">$+\,C$</span></td></tr>
</table></div>
<a class="jump" href="#chapter6">原函数为什么只差一个常数 @arrow-up-right@</a></article>

<article id="equivalents"><h2>极限与等价无穷小</h2>
<p class="lead">两个量的比值趋于 1，就有相同的主项。若相减时主项抵消，继续找下一项。</p>
<div class="lookup">
$ \lim_{x\to0}\frac{\sin x}{x}=1$
$ \lim_{x\to+\infty}\left(1+\frac1x\right)^x=\lim_{x\to0}(1+x)^{1/x}=e$
</div>
<p>下表均取 $x\to0$，其中 $a>0$，$a\ne1$，$\alpha\ne0$。</p>
<div class="tab"><table><tr><th>无穷小</th><th>等价主项</th></tr>
<tr><td>$\displaystyle \sin x,\ \tan x,\ \arcsin x,\ \arctan x$</td><td>$\displaystyle x$</td></tr>
<tr><td>$\displaystyle e^x-1,\ \ln(1+x)$</td><td>$\displaystyle x$</td></tr>
<tr><td>$\displaystyle a^x-1$</td><td>$\displaystyle x\ln a$</td></tr>
<tr><td>$\displaystyle (1+x)^\alpha-1$</td><td>$\displaystyle \alpha x$</td></tr>
<tr><td>$\displaystyle 1-\cos x,\ e^x-1-x$</td><td>$\displaystyle \frac{x^2}{2}$</td></tr>
<tr><td>$\displaystyle x-\sin x$</td><td>$\displaystyle \frac{x^3}{6}$</td></tr>
<tr><td>$\displaystyle \tan x-x$</td><td>$\displaystyle \frac{x^3}{3}$</td></tr>
</table></div>
<a class="jump" href="#limits">两个重要极限的由来 @arrow-up-right@</a></article>
<article id="rules"><h2>积分方法与定积分</h2>
<p class="lead">看到复合函数与内层导数相乘，可以考虑换元。若乘积中的一个因子求导后更简单，可以考虑分部积分。</p>
<h3 id="substitution">换元法</h3><p>设 $g$ 连续可导，$f$ 在 $g$ 的值域上连续，$F'=f$。</p>
<div class="lookup">
$ \int f(g(x))g'(x)\,\mathrm dx=F(g(x))+C$
$ \int_a^b f(g(x))g'(x)\,\mathrm dx=\int_{g(a)}^{g(b)} f(u)\,\mathrm du$
</div>
<p>例如令 $u=x^2$，则 $2x\,\mathrm dx=\mathrm du$。当 $x$ 从 $0$ 变到 $2$，$u$ 就从 $0$ 变到 $4$。</p>
$ \int_0^2 2x\cos(x^2)\,\mathrm dx=\int_0^4\cos u\,\mathrm du=\sin 4 $
<h3 id="by-parts">分部积分</h3><p>设 $u,v$ 连续可导。右侧的 $[uv]_a^b$ 表示 $u(b)v(b)-u(a)v(a)$。</p>
<div class="lookup">
$ \int u\,\mathrm dv=uv-\int v\,\mathrm du$
$ \int_a^b u\,\mathrm dv=[uv]_a^b-\int_a^b v\,\mathrm du$
</div>
<p>例如取 $u=x$，$\mathrm dv=\cos x\,\mathrm dx$。于是 $\mathrm du=\mathrm dx$，可取 $v=\sin x$。</p>
$ \int x\cos x\,\mathrm dx=x\sin x-\int\sin x\,\mathrm dx $
<figure class="insight"><canvas role="img" data-graph="parts" aria-label="抛物线把单位正方形分成竖切和横切两块"></canvas><figcaption>沿 $v=u^2$ 从 $(0,0)$ 走到 $(1,1)$。下方竖切得 $\int_0^1v\,\mathrm du=\tfrac13$，上方横切得 $\int_0^1u\,\mathrm dv=\tfrac23$。两块相加，恰好填满正方形。</figcaption></figure><h3>微积分基本定理</h3><p>设 $f$ 在 $[a,b]$ 上连续，$F'=f$。当 $a<x<b$ 时，变上限积分 $\Phi(x)$ 的导数等于被积函数在 $x$ 处的值。</p>
<div class="lookup">
$ \Phi(x)=\int_a^x f(t)\,\mathrm dt,\qquad \Phi'(x)=f(x)$
$ \int_a^b f(x)\,\mathrm dx=F(b)-F(a)$
</div>
<p>若上下限 $u(x),v(x)$ 均可导且取值在 $(a,b)$ 内，分别对两个端点用链式法则。</p>
$ \begin{aligned}&\frac{\mathrm d}{\mathrm dx}\int_{u(x)}^{v(x)}f(t)\,\mathrm dt\\[3pt]&= f(v(x))v'(x)-f(u(x))u'(x).\end{aligned}$
<h3>对称区间</h3><p>设 $a>0$，$f$ 在 $[-a,a]$ 上可积。</p>
<div class="lookup">
$ \int_{-a}^{a} f(x)\,\mathrm dx=\int_0^a [f(x)+f(-x)]\,\mathrm dx$
</div>
<p>奇函数左右抵消，偶函数左右相等。</p>
<a class="jump" href="#chapter8">从累积量到变化率 @arrow-up-right@</a></article>
<article id="identities"><h2>常用恒等式</h2>
<p class="lead">和角公式拆开差商，半角公式揭示无穷小的阶，降幂公式把平方化成可直接积分的项。</p>
<h3>平方关系</h3>
<div class="lookup">
$ \sin^2x+\cos^2x=1$
$ 1+\tan^2x=\sec^2x$
$ 1+\cot^2x=\csc^2x$
</div>
<h3>和角与倍角</h3>
<div class="lookup">
$ \sin(x\pm y)=\sin x\cos y\pm\cos x\sin y$
$ \cos(x\pm y)=\cos x\cos y\mp\sin x\sin y$
$ \sin 2x=2\sin x\cos x$
$ \cos 2x=\cos^2x-\sin^2x$
</div>
<h3>半角与降幂</h3>
<div class="lookup">
$ 1-\cos x=2\sin^2\frac{x}{2}$
$ \sin^2 x=\frac{1-\cos2x}2,\quad \cos^2 x=\frac{1+\cos2x}2$
</div>
<h3>指数与对数</h3><p>下式中 $u,v>0$，$a>0$ 且 $a\ne1$。</p>
<div class="lookup">
$ \ln(uv)=\ln u+\ln v$
$ \ln(u/v)=\ln u-\ln v$
$ \ln(u^\alpha)=\alpha\ln u$
$ \log_a u=\frac{\ln u}{\ln a},\quad a^x=e^{x\ln a}$
</div>
<a class="jump" href="#expLimit">取对数理解指数极限 @arrow-up-right@</a></article>
