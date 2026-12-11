# 附录 A　标量相关与带权短平均

令 $P^+(1)=1$，$x=\lfloor X\rfloor$，$U=\log\log x$，$\rho_2=1-\log 2$。在两个阈值同为 $\sqrt X$ 的联合计数中，**带权短平均可以取得 $O(U^{-1/10})$ 的平方均值。把这个结果代入 012 的式 (10.5)，固定逼近精度下的因子化能量也有同一速度。** [012 固定稿，§§2–4、10–11](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf)

## 联合计数恰由一个移位标量控制

取 $g_x(n)=(-1)^{\sum_{\sqrt x<p\le x}v_p(n)}$，$\mu=1-2\log2$，$F_x=g_x-\mu$。在 $n\le x$ 每个数至多有一个大于 $\sqrt x$ 的素因子，按重数计也是如此；光滑指标恰等于 $(1+g_x(n))/2$。直接计倍数与 Mertens 素数倒数估计给
$$
 x^{-1}\sum_{n\le x}g_x(n)
 =1-2\sum_{\sqrt x<p\le x}p^{-1}+O(\pi(x)/x)=\mu+O(1/\log x).
$$
把 $n=x$ 单独丢掉即可同时照顾 $n+1$。素数的平方是整数，$\sqrt{\lfloor X\rfloor}$ 与 $\sqrt X$ 截得同一组素数。对实数端点也就有
$$
 J(X)-\rho_2^2=\tfrac14 C(x)+O(1/\log x),\qquad
 C(x)=x^{-1}\sum_{1\le n<x}g_x(n)F_x(n+1).
 \tag{1}
$$
这是 012 命题 2.2 的 $J=2$ 分档、两端标签均为 $-1$。命题给出每个截止值的 $o(1)$，没有给出幂速。即使边缘概率精确等于 $\rho_2$，在独立的二乘二概率表的两个对角项加 $a_x$，另两项减 $a_x$，也可实现任意充分小的 $a_x\downarrow0$。这个例子检验的是从仅含极限和边缘的陈述作速率推断，未将其假装成整数的分解规律。

## 引理　同一尺度上量化式 (2.12)

固定 $D\ge1,\ 0<s_0<s_1,\ 0<\lambda<C,\ A>0$。取
$$
 B=\lfloor(\log x)^{1/4}\rfloor,\quad T=\lfloor B^{0.32}\rfloor,\quad
 \lambda T\le L\le CT,\quad |a|\le AT,\quad
 G(n)=\prod_{\substack{p\mid n\\p\in\mathcal P}}\frac{1+p^{-v/B}}2 ,
$$
其中 $a,L$ 为整数，$v\ge0$，$\mathcal P$ 为 $(B^{1000},e^{4B}]$ 内的任意素数子集。对所有余数 $r\bmod D$ 有
$$
 \frac1{Tx}\sum_{s_0Tx\le n\le s_1Tx}
 \left|\frac1L\sum_{\substack{a<i\le a+L\\i\equiv r\ (D)}}
                F_x(n+i)G(n+i)\right|^2
 \ll_{D,s_0,s_1,\lambda,C,A} U^{-1/10}.
 \tag{2}
$$
这覆盖原文 §10 在固定块划分下实际使用的长度、起点与权。常数容许依赖固定模数和块几何。原文式 (2.12) 另允许更一般的长度和两个先后取的极限。

**一元中心。** 若 $x^{2/3}\le S\le C' Tx$，则
$$
 S^{-1}\sum_{m\le S}F_x(m)
 \ll_{C'}\frac{1+|\log(S/x)|+\log(2T)}{\log x}
 \quad\text{（绝对值估计）。} \tag{3}
$$
对 $S\le x$，用 $\sum_{\sqrt x<p\le S}1/p=\log(\log S/\log\sqrt x)+O(1/\log x)$ 和 $\pi(S)/S\ll1/\log x$。对 $S>x$，单素数整除计数的取整总误差为 $O(\pi(x)/S)$。若有两个带内因子（含重数），其中一个在 $(\sqrt x,\sqrt S]$。这类整数比例至多 $\sum_{\sqrt x<p\le\sqrt S}1/p\ll_{C'}(1+\log(2T))/\log x$。在此范围 $S<x^{3/2}$，差值逐数有界，由此得到 (3)。

**主字符。** 对 $q\mid D$ 和 $Y\asymp Tx$，证明
$$
 Y^{-1}\left|\sum_{Y<k\le2Y}F_x(k)G(k)\mathbf1_{(k,q)=1}\right|
 \ll_D (\log x)^{-5/8},
 \tag{4}
$$
其中常数也依赖 $Y/(Tx)$ 的固定双边界。置 $Q=\prod_{p\in\mathcal P}p$，写 $G(k)=\sum_{d\mid(k,Q)}b_d$，其中 $b_p=(p^{-v/B}-1)/2$，在平方自由 $d\mid Q$ 上相乘。在 $x$ 充分大时 $p\in\mathcal P$ 全小于 $\sqrt x$，全不除 $D$。有
$$
 W=\sum_{d\mid Q}|b_d|/d\ll B^{1/2},
 \qquad \sum_{d\mid Q}|b_d|\log d/d
 \le W\sum_{p\le e^{4B}}\log p/p\ll WB.
$$
对互素条件作 $\sum_{e\mid(q,k)}\mu_{\mathrm M}(e)$ 展开，$\mu_{\mathrm M}$ 是 Möbius 函数。写 $k=del$，$F_x(del)=F_x(l)$。当 $d\le x^{1/4}/D$ 时对 $S=Y/(de),2Y/(de)$ 用 (3)，费用为 $O((1+\log(2T)+\log(2de))/(de\log x))$。其余各项以 $O(1/(de))$ 限制，因倍数个数不超过 $2Y/(de)$。尾部 $\sum_{d>x^{1/4}/D}|b_d|/d\ll_D WB/\log x$。相加给 $O_D(B^{1/2}(B+\log(2T))/\log x)$，即 (4)。

对两个实值 1-有界乘性函数 $g_xG\chi_0,G\chi_0$ 分别使用 Matomäki–Radziwiłł 定理 1，$\chi_0$ 模 $q$ 主字符，窗口 $H\asymp_D T$，原点 $[Y,2Y]$。以 $\delta=(\log H)^{-1/10}$ 代入，例外原点比例
$$
 \ll\delta^{-2}\big((\log H)^{1/3}H^{-\delta/25}
                    +(\log Y)^{-1/50}\big).
$$
余下原点的短长差至多 $\delta+O(\log\log H/\log H)$，例外上用常数。因 $\log H\asymp U$，$\log Y\asymp\log x$，归一平方均值为 $O_D(U^{-1/5})$。再取系数 $1,-\mu$ 的组合，用 (4) 处理其长平均。[MR 定理 1，原刊 pp. 1015–1016](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf#page=2)

**非主字符。** 若 $\chi\bmod q$ 非主，阶为 $m$，对 $G\chi,g_xG\chi$ 均使用修订后的 MRT 定理 A.1。在 $p\le\sqrt x$，标签 $g_x(p)=1$，且 $1/2\le G(p)\le1$。由 $1-a\Re z=a(1-\Re z)+(1-a)$，两函数的最小距离平方均至少是
$$
 \tfrac12\inf_{|t|\le Y}\sum_{p\le\sqrt x}
                  (1-\Re(\chi(p)p^{-it}))/p
 \ \ge\ U/(8m^2)-O_D(1).
$$
为核增长的 $Y$，取 $\sigma=1+1/\log x$。把截断素数和换成全体素数的 $p^{-\sigma}$ 权误差 $O(1)$。$|t|\le1$ 用非主 $L(\sigma+it,\chi)$ 的紧集上界；$1<|t|\le Y\le x^2$ 用 $1-\Re z\ge(1-\Re z^m)/m^2$ 与 $|\zeta(\sigma+imt)|\ll(\log(3+|mt|))^{3/4}$。这给上式，有限个除 $q$ 的素数吸入常数。定理 A.1 的平方均值上界为
$(1+M)e^{-M}+O((\log\log H/\log H)^2+(\log Y)^{-1/50})$，其中 $M$ 是所述最小距离平方；对固定 $q$ 合计 $O_D(U^{-1/5})$。[012 引理 2.6 与式 (2.15)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=11) · [MRT 修订稿，附录 A](https://arxiv.org/abs/1503.05121v3)

**恢复余数与原点。** 对每个 $n\bmod D$ 固定 $r'=n+r\bmod D$，置 $d_0=(r',D)$，$q=D/d_0$。将 $n+i=d_0 k$，$k\equiv r'/d_0\bmod q$ 是单位类，且 $G(d_0k)=G(k),F_x(d_0k)=F_x(k)$。分解成模 $q$ 字符的有限和。短区间长度 $H=L/d_0$，归一化多 $1/d_0$，取整费用 $O_D(1/L)$。原点 $(n+a)/d_0$ 落在固定多个 $Y\asymp Tx$ 的二进区间，映到整数的重数至多 $d_0+1$。这些常数与 $x,v,\mathcal P$ 无关。(2) 成立，并保留指数余量。

## 固定精度下的代入

式 (10.4) 的每个块量是 (2) 中表达式的有限线性组合。固定全部近似数据 $\mathfrak F$，用三角不等式于平方均值范数，费用至多系数绝对值和的平方。式 (10.5) 的每项是两个块量的积，乘有界权。再用 Cauchy–Schwarz，及 $L_aL_b/(MT)=O_{\mathfrak F}(1)$，可得**式 (10.5) 整体** $O_{\mathfrak F}(U^{-1/10})$。这一步在同一对 $B(x),x$ 上直接成立。
