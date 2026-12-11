# 相邻整数的最大素因子严格排序：逐截点误差

**日期与审查状态。** 2026-12-11（UTC）。此推论由 AI 写成，并由另一 AI 独立作纸面复核。稿件未经人工同行评审，结果尚未形式化。

**文献输入。** 证明使用已公开的全参数联合估计 (1)，其中绝对误差为 $(\log\log X)^{-1/100}$ 量级。Dickman–de Bruijn 函数的性质见已发表的 Hildebrand–Tenenbaum 综述 §1、式 (1.5)–(1.7) 及 §2。定性排序的文献对照为 OpenAI 012 预印本推论 1.2。 [全参数联合估计，固定版本](https://github.com/lXiaoSel1/two-point-local-limit-notes/blob/db508a98838a830dfecd8c1190701c532a172b60/adjacent-smooth/adjacent-smooth-all-parameters.zh.md) · [Hildebrand–Tenenbaum，期刊 DOI](https://doi.org/10.5802/jtnb.101) · [012 预印本推论 1.2](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=2)

**推论。** 约定 $P^+(1)=1$。对每个充分大的实数 $X$，令 $U=\log\log X$，有
$$
 \frac1X\#\{1\le n\le X:P^+(n)<P^+(n+1)\}
       =\frac12+O(U^{-1/200}).
$$
反向严格排序同样成立，常数为绝对常数。两种密度的定性结论见 OpenAI 012 推论 1.2；下述速率使用固定提交的全参数纸面定理 (1)，其绝对误差为 $O(U^{-1/100})$。[012 原稿，第 2 页](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=2) · [全参数定理，固定版本](https://github.com/lXiaoSel1/two-point-local-limit-notes/blob/db508a98838a830dfecd8c1190701c532a172b60/adjacent-smooth/adjacent-smooth-all-parameters.zh.md)

**证明。** 写 $M=\lfloor X\rfloor$。保留 $2\le n\le M-1$，在
$$
 (s_n,t_n)=\left(\frac{\log P^+(n)}{\log X},
                    \frac{\log P^+(n+1)}{\log X}\right)\in(0,1]^2
$$
各放质量 $1/X$，得有限测度 $\mu$。两坐标共用 $\log X$，故 $s_n<t_n$ 等价于原排序。删去 $1,M$ 的总误差至多 $2/X$，第二个坐标始终来自不大于 $X$ 的整数。

置 $F(0)=0,\ F(s)=\rho(1/s)$（$0<s\le1$）。Dickman 函数连续、非增且趋于零，故 $F$ 是 $[0,1]$ 上连续的分布函数，$F(1)=1$。记对应概率测度为 $\nu$，$\epsilon=U^{-1/100}+X^{-1}$。对 $a,b\in(0,1]$，用全参数定理取 $u=1/a,\ v=1/b$ 得
$$
 \left|\mu([0,a]\times[0,b])-F(a)F(b)\right|\ll\epsilon
$$
且常数对 $a,b$ 一致。若一个端点为零，则两项同为零。因此每个半开矩形 $(a,b]\times(c,d]$ 的 $\mu$ 与 $\nu\otimes\nu$ 质量差均为 $O(\epsilon)$，这是四个上述分布函数值的容斥。[Dickman 函数的性质，§2 引理 2.5](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=17)

取整数 $m\ge2$。由连续性可取 $0=z_0<z_1<\cdots<z_m=1$，$F(z_j)=j/m$。在竖条 $s\in I_j=(z_{j-1},z_j]$ 内，$t>z_j$ 的点均满足 $s<t$，满足 $s<t$ 的点均有 $t>z_{j-1}$。故用下、上阶梯 $I_j\times(z_j,1]$ 和 $I_j\times(z_{j-1},1]$ 夹住严格排序事件。每个阶梯只需 $m$ 个矩形。乘积测度下两阶梯质量分别为
$$
 \frac1m\sum_{j=1}^m(1-j/m)=\frac12-\frac1{2m},\qquad
 \frac1m\sum_{j=1}^m(1-(j-1)/m)=\frac12+\frac1{2m}.
$$
所夹对角区域的乘积质量为 $1/m$；半开端点使落在分位线上的实际原子也逐点满足夹逼。还原两个整数端点后，误差 $O(m^{-1}+m\epsilon+X^{-1})$。取 $m=\lceil U^{1/200}\rceil$ 即得。交换坐标同证反向排序。
