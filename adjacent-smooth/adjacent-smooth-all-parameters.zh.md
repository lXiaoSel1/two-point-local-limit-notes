# 所有截止值和所有参数的相邻光滑数律

**日期。** 2026 年 12 月 11 日（UTC）。

**证明状态。** 这是一份依所列文献估计推出的纸面证明。证明由 AI 写成，并由另一 AI 独立复核。稿件未经人工同行评审，本文结果尚未作 Lean 形式化。 [固定平方根阈值的配套证明](adjacent-square-root-smooth.zh.md)

**文献输入。**

- OpenAI *The joint Dickman law for consecutive integers*（2026 年 9 月 24 日）是预印本。本文使用固定版本 §§3–10 的局部素数乘积律、筛与矩估计以及核构造。引用的逐截止估计和参数核算全文随配套证明及其七份附录提供。 [OpenAI 012 固定版本](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf) · [配套证明及附录](adjacent-square-root-smooth.zh.md#证明附录)
- Matomäki–Radziwiłł *Multiplicative functions in short intervals II*，arXiv:2007.04290v1，定义 1.6、定理 1.7 和推论 1.10(ii)，用于复值乘性函数的短区间比较和小均值估计。作者书目列为预印本，截至本文日期未查到期刊发表记录。配套的标量附录另引已发表的 Matomäki–Radziwiłł（2016）定理 1 和 Matomäki–Radziwiłł–Tao（2015）定理 A.1，后者使用 arXiv v3 的修订证明。 [MR II 定理 1.7](https://arxiv.org/pdf/2007.04290v1#page=7) · [MR II 推论 1.10(ii)](https://arxiv.org/pdf/2007.04290v1#page=9) · [Matomäki 书目](https://users.utu.fi/ksmato/publications/) · [MR 2016](https://doi.org/10.4007/annals.2016.183.3.6) · [MRT 修订版定理 A.1](https://arxiv.org/pdf/1503.05121v3#page=20)
- Hildebrand–Tenenbaum *Integers without large prime factors* 已发表于 *Journal de Théorie des Nombres de Bordeaux* **5**（1993），411–484 页。本文使用式 (1.8) 的一元估计在式 (1.9) 的范围内的特例。该文定理 1.1 给出式 (1.10) 的更宽范围。Dickman 函数的微分关系及渐近分别见式 (1.5) 和 (1.7)。 [期刊及 DOI](https://doi.org/10.5802/jtnb.101) · [第 415 页的估计与范围](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=6)
- 另用经典素数定理、Mertens 估计和所引概率不等式。 [Montgomery–Vaughan 的素数定理出处](https://assets.cambridge.org/97805218/49036/excerpt/9780521849036_excerpt.pdf#page=5)

本文没有使用 Elliott 仓库的四项输入。以下定理的加性误差 $O(U^{-1/100})$ 在所有 $u,v\ge1$ 上一致。相对误差 $O(U^{-1/200})$ 的范围见式 (2)。每个截止值上更快的 $O((\log X)^{-c})$ 误差仍待证明。

**定理。** 令 $P^+(1)=1$，$\rho$ 为 Dickman–de Bruijn 函数。存在绝对常数 $C,X_0$，对每个实数 $X\ge X_0$，令 $U=\log\log X$，则
$$
 \sup_{u,v\ge1}\left|
 \frac1X\sum_{1\le n\le X}{\bf1}_{P^+(n)\le X^{1/u}}
                         {\bf1}_{P^+(n+1)\le X^{1/v}}
       -\rho(u)\rho(v)\right|\le C U^{-1/100}.                 \tag{1}
$$
两处固定阈值也可改为 $n^{1/u},(n+1)^{1/v}$，或两端都用 $n$ 作底。特别地，在
$$
 1\le u,v\le\frac{\log U}{500\log\log U}                         \tag{2}
$$
上，每种计数的归一值均为 $\rho(u)\rho(v)(1+O(U^{-1/200}))$，一致于 $X,u,v$。

本文以[平方根阈值证明](adjacent-square-root-smooth.zh.md)及其附录中的逐截止估计为引理。以下逐项证明，改变标签后，放大、平方能量和最后的乘性短平均仍对全参数一致。

## 一元中心

取 $x=\lfloor X\rfloor$，在内部估计写 $U_x=\log\log x$，用 $V=\log U_x$ 截参数。先设 $1\le u,v\le V$，令 $y=X^{1/u},\ z=X^{1/v}$。使用实数 $X$ 定阈值，求和至 $n<x$；与原归一计数的差 $O(1/x)$。记
$$
 A_t(k)={\bf1}_{P^+(k)\le t},\qquad F_z(k)=A_z(k)-\rho(v).
$$
$A_t$ 完全乘性且 $0\le A_t\le1,\ |F_z|\le1$。对于
$x^{2/3}\le S\le 10Tx$，其中 $T\le e^{U_x/50}$，有
$$
 \left|S^{-1}\sum_{k\le S} F_z(k)\right|
 \ll\frac{1+|\log(S/x)|+V\log(2V)}{\log x}.                    \tag{3}
$$
事实上 $w=\log S/\log z=v\,\log S/\log X\le 2V$。若 $S\ge z$，由经典式 $\Psi(S,z)/S=\rho(w)(1+O(\log(w+1)/\log z))$，常数统一。取固定 $\epsilon=1/10$，即使较小的 de Bruijn 区间 $1\le w\le(\log z)^{3/5-\epsilon}$ 亦含全范围。若 $S<z$，则 $\Psi(S,z)=\lfloor S\rfloor,\ \rho(w)=1$。由 $t\rho'(t)=-\rho(t-1)$（$t>1$）、$\rho(t)=1$（$0<t\le1$），有 $|\rho(w)-\rho(v)|\le|\log(w/v)|\ll(1+|\log(S/x)|)/\log x$。遂得 (3)。两端点 $S=x$ 及标签 $A_y$ 同理。固定常数 $10$ 可换成任何固定正数。[一元公式 (1.5)–(1.10)，含明确的统一范围](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=6)

## 用 0/1 标签做同一截止值的放大

置 $\delta=U_x^{-1/100}$ 和 $C_{u,v}=x^{-1}\sum_{n<x} A_y(n)F_z(n+1)$。若 $|C_{u,v}|\ge2\delta$，用平方根证明 的同一个截断 $\phi$、$K=\lfloor U_x^{9/10}\rfloor$、尾常数 $(\log U_x)/4$ 及分离网格 $e^{U_x/40}\le B\le e^{U_x/20}$，$T=\lfloor B^{.32}\rfloor$。选权引理只测试 $|h|\le2$，代入 $h(n)=\phi(n/x)A_y(n)F_z(n+1)$ 后，仍有一个该网格的 $B$ 满足 $|I_{1,x}|/B\gg\delta$。所有参与重排的系数 $a,b,c\le e^{4B}<\min(y,z)$，因为 $\log\min(y,z)\ge\log X/V$。故 $A_y(am)=A_y(m)$，且 $F_z(ak)=F_z(bk)=F_z(ck)=F_z(k)$。[分离网格的有界测试估计](appendices/b-separated-amplification.zh.md) · [012 §4.6 原式 (4.9)–(4.10)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=34)

具体说，按原式令 $w_{c,m}\ge0$ 为外权（含 $1/x$ 及原支撑），$H_{c,m}$ 为含 $F_z(am+1)$ 的内和。则
$$
 |I_{1,x}|^2
 \le\Big(\sum w_{c,m}|A_y(m)|^2\Big)\sum w_{c,m}|H_{c,m}|^2
 \le V_{B,x}I_{2,x},\qquad V_{B,x}\ll B/T .
$$
因此标签为零时也有效。对角上界只用 $|F_z|^2\le4$，从而在同一 $x,B$ 上有
$$
                 I_{2,x}^{\rm off}/(BT)\gg U_x^{-1/50}.         \tag{4}
$$
真实图到主项核的误差 $O(U_x^{-1/40})$ 同样保留。§5 重排两端只使用上述 $F_z$ 的小乘数不变性；§§5–9 的切割范数允许依赖整矩阵的任意有界标签，端点图、缺边事件、截断、投影、采样及 CRT 查询均由同一位置和系数决定。实际 $F_z$ 的符号和 $\rho(v)$ 均不进入这些常数。§10 的真正算术需求是下面对 $F_zG_\xi$ 的均方界。[从真实非对角到主项核的逐项估计](adjacent-square-root-smooth.zh.md) · [独立站点采样估计](appendices/f-finite-sampling.zh.md)

## 主核所需的统一余数类短平均

对实际全窗口 ${\cal P}=(B^{1000},e^{4B}]\cap\mathbb P$，用原公平分割因子
$$
 G_\xi(k)=\prod_{\substack{p\mid k\\p\in{\cal P}}}
              \frac{1+\exp(i\xi\log p/B)}2,\quad \xi\in\mathbb R .
$$
若 $q\le U_x^{1/4}$，位置块 $J=(a,a+L]$ 满足 $T/(3U_x)\le L\le2T/U_x$、$0\le a\le (U_x^{O(1)}+1)T$（此处多项式次数固定），则
$$
 \frac1{Tx}\sum_{Tx/U_x\le n\le3Tx}\ 
 \sum_{r\bmod q}
 \left|\frac1L\sum_{\substack{i\in J\\i\equiv r\bmod q}}
                  F_z(n+i)G_\xi(n+i)\right|^2
 \ll U_x^{-9/5}.                                                \tag{5}
$$
以下验证 (5) 中变化的输入。按 $(n+r,q)=d\mid q$ 分组，令 $q'=q/d,\ H=L/d$。所用二进起点 $Y$ 在 $cTx/(dU_x)$ 与 $C Tx/d$ 之间。因此 $\log H\asymp U_x,\ |\log(Y/x)|\ll U_x$。对主、非主字符，分别将 $(A_zG_\xi)\chi-\rho(v)G_\xi\chi$ 中的两个 1-有界乘性函数代入定理，再按 $\rho(v)\in[0,1]$ 相减。[余数类分解和 (5) 的固定点版本](appendices/g-fourier-main-kernel.zh.md)

**主字符。** 令 $\chi=\chi_0\bmod q'$，记 $D^2(f,t;Y)=\sum_{p\le Y}(1-\Re(f(p)p^{-it}))/p$。$t=0$ 处两函数皆满足
$$
 D^2(f,0;Y)\le\log B+O(\log(2q)+\log(2V)).
$$
因为 $\Re G_\xi(p)\ge0,\ \sum_{p\in{\cal P}}1/p\le\log B+O(1)$，且 $z<p\le Y$ 的倒数和至多 $\log(2V)+O(1)$。令 $Z=\min(z,\sqrt x)$，则 $\log\log Z\ge U_x-\log(2V)+O(1)$。在 $p\le Z,\ p\notin{\cal P},\ p\nmid q'$ 两函数均等于 1。置 $\sigma=1+1/\log Z$，Euler 乘积和 Chebyshev 分部求和给
$$
 \sum_{p\le Z}(1-\cos(t\log p))/p
       =\log\log Z-\log|\zeta(\sigma+it)|+O(1).
$$
统一误差来自 $p\le Z$ 换权及 $p>Z$ 拖尾，各自的绝对误差为 $O(1)$；素数幂 $\ge2$ 同样绝对有界。任意固定 $A>0$，在 $U_x^{-A}\le|t|\le1$ 用 1 处简单极点，在 $1\le |t|\le Y$ 用 $|\zeta(\sigma+it)|\ll(\log(3+|t|))^{3/4}$。删去 ${\cal P}$ 与 $p\mid q'$ 最多再付 $2\log B+O(\log(2q))$。后一个区间得到
$$
 D^2(f,t;Y)\ge U_x/4-2\log B-O(\log(2q)+\log(2V)),
$$
前一区间首项可换成 $U_x-O_A(\log U_x)$。由 $3\log B\le3U_x/20$，极小点 $|t_{f,Y}|\le U_x^{-A}$，一切常数独立于 $\xi,v$。[012 引理 2.6 所用的 $\zeta$ 界](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=11)

长区间的两个比较项在相减后须有 (3) 的中心。令 $\lambda_p=(e^{i\xi\log p/B}-1)/2$，按每个 $p\in\mathcal P$ 的有无展开 $G_\xi(k)=\sum_{b\mid k}\lambda_b$，其中下标 $b$ 只取 ${\cal P}$ 上无平方因子整数，$\lambda_b=\prod_{p\mid b}\lambda_p$。Euler 乘积给 $\sum |\lambda_b|/b\ll B$，$\sum |\lambda_b|\log b/b\ll B^2$。再展开 ${\bf1}_{(k,q')=1}=\sum_{e\mid(k,q')}\mu(e)$。所有 $e\mid q'$ 与 $b$ 互素且 $A_z(be)=1$。当 $b\le x^{1/4}/q'$，$S=Y/(be),2Y/(be)$ 均落入 (3) 的范围（常数上端可放宽）。将 (3) 乘 $1/(be)$ 后加总。较大 $b$ 直接用 $|F_z|\le1$，以对数一阶矩处理 $\sum_{b>x^{1/4}/q'} |\lambda_b|/b$。所得为
$$
 \left|\frac1Y\sum_{Y<k\le2Y}F_z(k)G_\xi(k)\chi_0(k)\right|
 \ll q'\frac{B^2+B(U_x+\log(2q')+V\log(2V))}{\log x}
 =o(U_x^{-10}).                                                \tag{6}
$$
若某个长区间端点 $Y/(be)<z$，(3) 已专门计入其整数部分。主字符的两个原函数各应用短区间定理 1.7，取参数 $U_x^{-9/10}$；因上述极小频率很小，其扭曲长平均可换为普通长平均。误差和例外集参数与[附录 G 式 (2) 的短平均证明](appendices/g-fourier-main-kernel.zh.md)相同。具体地正常原点的误差 $O(U_x^{-9/10}+\log\log H/\log H+(\log Y)^{-c_0})=O(U_x^{-9/10})$，其余原点比例 $\ll H^{-U_x^{-9/10}/15}+Y^{-U_x^{-36/10}/10^{16}}$ 可吸收。取普通平方平均后使用 (6)。[定理 1.7](https://arxiv.org/pdf/2007.04290v1#page=7)

**非主字符。** 设 $\chi$ 阶为 $m\le q'$。对 $|t|\le1$，局部 Euler 乘积及非主字符按周期相消给 $|L(\sigma+it,\chi)|\ll\log(2q')$，从 $p\le Z$ 去掉坏素数后，两个函数的距离平方均 $\gg U_x$。对 $1\le|t|\le Y$，在该好集逐项取 $m$ 次幂，利用 $1-\Re\omega\ge(1-\Re\omega^m)/m^2$（$|\omega|=1$）。上面 $\zeta$ 的估计可用于 $m|t|\le x^3$，故距离平方
$$
 \ge m^{-2}\big(U_x/4-2\log B-O(\log(2q)+\log(2V))\big)
 \gg U_x^{1/2}.
$$
推论 1.10(ii) 对两个函数的短均值给同一平方误差 $O(U_x^{-9/5})$。恢复余数类，因 $d\mid q$ 的每个素因子皆小，$F_z(dk)=F_z(k),\ G_\xi(dk)=G_\xi(k)$。对单位类做字符 Parseval，系数为 $1/(d^2\varphi(q'))$；对原点求和的重数最多 $d$，相应块总长 $O(Tx/d)$，最后 $\sum_{d\mid q}d^{-2}\le\zeta(2)$。这证明 (5)。[推论 1.10(ii)](https://arxiv.org/pdf/2007.04290v1#page=9) · [余数类 Parseval 的原展开](appendices/g-fourier-main-kernel.zh.md)

## 回到真实计数

式 (5) 是平方根证明 最终主核所需的全部标签输入。宽 $U_x^{-2}$ 平滑公平分割的频率 $\ell^1$ 范数仍为 $O(\Delta^{-1}\log(2U_x))$，其中最短格宽 $\Delta\ge U_x^{-4/5}$。奇异级数取除数截断 $U_x^{1/5}$。把 (5) 用在匹配的两个余数向量，再按块面积和原点归一求和，费用 $O(U_x^{-9/5}\Delta^{-2}\log^3(2U_x))$；除数尾 $O(U_x^{-3/20})$，其余边界和平滑项见[主核估计第二节](appendices/g-fourier-main-kernel.zh.md)。所以主项核仍为 $O(U_x^{-1/8})$。式 (4) 的实际同一 $x,B$ 上，
$$
 {|I^{\rm off}_{2,x}|\over BT}
 \ll U_x^{-1/10}+B^{-.03}+U_x^{-1/40}+U_x^{-1/8}
 =o(U_x^{-1/50}).
$$
这排除 $|C_{u,v}|\ge2\delta$。由 (3) 在 $S=x$ 的 $y$ 版本，恢复 $x^{-1}\sum A_y(n)=\rho(u)+O((1+V\log(2V))/\log x)$，从而得 $1\le u,v\le V$ 上的 (1)。没有对参数取并集，整个证明的常数与 $u,v$ 无关。每个二元组可选不同的 $B$，上界对全部候选 $B$ 同时适用。

**外段。** 若 $u>V$，则联合事件包含于 $P^+(n)\le X^{1/V}$，且 $0\le\rho(u)\rho(v)\le\rho(V)$。若 $v>V$，同用第二端的一元事件，平移一位至多损两个端点。两者在 $V$ 处皆可用 (3)。由 $t\rho(t)=\int_{t-1}^{t}\rho(s)\,ds\le\rho(t-1)$ 及单调性，有 $\rho(V)\le1/\lfloor V\rfloor!\ll_A U_x^{-A}$ 对任何固定 $A>0$ 成立。故外段也在所需绝对误差内，包括 $X^{1/u}<2$ 或 $X^{1/v}<2$。最后 $U_x/U\to1$ 给实 $X$ 的式 (1)。

**逐点阈值。** 先略去 $n\le X/\log X$ 及 $n=\lfloor X\rfloor$，成本 $O(1/\log X)$。当 $t=u$ 或 $v$ 且 $1\le t\le V$，逐点条件异于冻结条件时，有一素数 $p$ 落在 $((X/\log X)^{1/t},X^{1/t}]$，整除相应整数。在 $n$ 或 $n+1$ 中分别计倍数，归一代价不超过
$$
 \sum_{(X/\log X)^{1/t}<p\le X^{1/t}}\frac1p+
 O\big(\pi(X^{1/t})/X+1/\log X\big)
 \ll \frac{\log\log X+V}{\log X}.
$$
这里两端素数倒数和使用 $\sum_{p\le w}1/p=\log\log w+c+O(1/\log w)$，主差为 $\log(\log X/(\log X-\log\log X))$。这一界同时覆盖第二端以 $n$ 和以 $n+1$ 作底。若有任一参数超过 $V$，略去的单个终点以外，逐点事件同样包含于冻结的一元 $V$ 事件。因此三种口径都有 (1)。

**相对精度。** 对固定 $c'>0,\ 2c'<1/100$，在 $1\le u,v\le c'\log U/\log\log U$ 内，Dickman 函数单调且 $\log\rho(t)=-(1+o(1))t\log t$。故 $\rho(u)\rho(v)\ge U^{-2c'+o(1)}$，相对误差统一为 $O(U^{-1/100+2c'+o(1)})$。取 $c'=1/500$，$1/100-2/500=3/500>1/200$，得到 (2)。[Dickman 函数式 (1.7)](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=6)

## 与已有结果的关系

OpenAI 012 定理 1.1 给出固定参数的全截点定性联合 Dickman 律。其 §11.3 式 (11.7) 给出冻结阈值的版本，两处的结论均为极限。本文的绝对误差对全部参数一致，并给出式 (2) 的定量相对范围。 [OpenAI 012 定理 1.1](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=2) · [式 (11.7)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=80)

Tao–Teräväinen 的定理 1.8 在冻结阈值下，对共同好截点集上的所有 $u,v\ge1$ 给出更快的绝对误差 $O((\log x)^{-c})$，其例外截点满足式 (1.15) 的对数测度界。文中给出 $u,v\le c'\log_2 x/\log_3 x$ 的相对渐近范围。本文处理每个充分大的实数截点，其相对范围为式 (2)。 [Tao–Teräväinen 定理 1.8](https://arxiv.org/html/2512.01739v2#S1.SS5)

Teräväinen 的定理 1.14 处理对数加权的相邻光滑数律。Wang 的普通密度结果依赖光滑数版的 Elliott–Halberstam 猜想。Jiang–Lü–Wang 的定理 1.4 给出位移区间中几乎所有位移的联合计数。本文采用普通初始区间计数，并固定相邻位移。 [Teräväinen 定理 1.14](https://arxiv.org/abs/1710.01195v2) · [Wang，JNT 223（2021）](https://doi.org/10.1016/j.jnt.2020.12.013) · [Jiang–Lü–Wang，Adv. Math. 409（2022）](https://doi.org/10.1016/j.aim.2022.108592)

## 配套证明和附录

- [固定平方根阈值的证明](adjacent-square-root-smooth.zh.md)
- [A　标量相关与带权短平均](appendices/a-scalar-and-short-averages.zh.md)
- [B　分离尺度的放大估计](appendices/b-separated-amplification.zh.md)
- [C　有限小素数模型](appendices/c-finite-prime-product-law.zh.md)
- [D　去对角与自适应余数检验](appendices/d-offdiagonal-and-crt.zh.md)
- [E　逐尺度积分核误差](appendices/e-integrated-kernel.zh.md)
- [F　可变精度的独立站点采样](appendices/f-finite-sampling.zh.md)
- [G　主项核的 Fourier 估计](appendices/g-fourier-main-kernel.zh.md)
