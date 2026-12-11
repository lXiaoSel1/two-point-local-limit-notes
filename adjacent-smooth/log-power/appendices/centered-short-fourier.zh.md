# 固定频率下，中心化光滑指标的短区间估计

**日期与审查状态。** 2026-12-11（UTC）。此引理由 AI 写成，并由另一 AI 独立作纸面复核及针对性核查。稿件未经人工同行评审，结果尚未形式化。[联合定理及其证明](../adjacent-smooth-log-power.zh.md)

**文献输入。** 次弧沿用 Tao–Teräväinen 预印本 v2 §§3.4–3.5 的分解和四素数表示数上界。主弧使用已发表的 Matomäki–Radziwiłł 定理 1、Matomäki–Radziwiłł–Tao 定理 A.1（用 arXiv v3 修订证明）、Ford 定理 1，以及 Hildebrand–Tenenbaum 定理 1.1 及式 (1.8)–(1.10)。素数倒数和乘积估计见 Montgomery–Vaughan 定理 2.7(d)–(e)。[完整文献表及版本](../README.md#sources-and-publication-status)

取固定 $A\ge 10^4,\ L=(\log X)^{1/A},\ U=\log\log X$。对实数 $1\le u\le U$ 固定 $y=X^{1/u}$，定义 $a_y(n)={\bf1}_{P^+(n)\le y}$，$f_u=a_y-\rho(u)$，$P^+(1)=1$，$e(t)=e^{2\pi i t}$。以下常数在 $u$ 及各频率上一致。固定任意绝对常数 $C$，假设 $|\log(Z/X)|\le CL$，$D$ 为正整数，$\frac12 L^{.995}\le\Lambda=\log D\le 2L$。则
$$
 \sup_{\alpha\in\mathbb R}\frac1{ZD}\int_Z^{2Z}
 \left|\sum_{t<n\le t+D} f_u(n)e(\alpha n)\right|\,dt
 \ll_{A,C}\Lambda^{-1/10}.                                                    \tag{1}
$$
因此对 $|\log(Y/X)|\le (C-1)L$ 有
$$
 \sup_\alpha (YD)^{-1}\sum_{1\le s\le Y}
 \left|\sum_{m=1}^D f_u(s+m)e(\alpha m)\right|\ll_{A,C} L^{-.09}.               \tag{2}
$$
删去 $s\le Y/L^2$ 的成本为 $O(L^{-2})$。在余下前缀按起点作二进分割，用非负被积函数延长末段；各档长度的和为 $O(Y)$，均满足 (1)。长度为整数，在开区间 $(s,s+1)$ 上短和的整数索引恒为 $s+1,\dots,s+D$；平移相位不变其绝对值。端部单位区间付 $O(1/Y)$。

## 次弧

令 $Q=\lfloor D\Lambda^{-10}\rfloor$。Dirichlet 逼近给出互素 $a,q$，$1\le q\le Q,\ |\alpha-a/q|\le 1/(qQ)$。当 $q>\Lambda^{1/2}$ 时常数中心的短和至多 $O(q)$。对 $a_y$ 作 Tao–Teräväinen §3.5 的 Ramaré 分解，这里明算重选尺度后的误差。设 $P_1=\Lambda^{100}, P_2=D^{1/2}$，$\omega(m)$ 只数该范围内的不同素因子。平均起点后，没有这些素因子的整数的贡献为 $O(\log P_1/\log P_2)$。确实每个整数对应起点长至多 $D$，在 $[Z,3Z]$ 可把筛的 Bonferroni 上界截在大于 $100\log\Lambda$ 的最近偶数 $k$。每一项的取整误差至多常数，共不超过 $(1+P_2)^{k+1}=Z^{o(1)}$ 项，独立模型的截断尾至多 $(e\sum_{P_1\le p\le P_2}p^{-1}/(k+1))^{k+1}\ll\Lambda^{-10}$，Mertens 乘积给所述界。凡有这些素因子的整数 $n$，对 $n=pm$ 求和，恒等权为 $1/(\omega(m)+{\bf1}_{p\nmid m})$。改成 $1/(1+\omega(m))$ 的平均成本至多 $\ll\sum_{p\ge P_1}p^{-2}+P_2/Z$，因为差只在 $p^2\mid n$。$a_y$ 完全乘性。

按倍长区间 $P\le p\le2P$ 分组。对任意 $|b(t)|\le1$ 支持于 $[Z,2Z]$，将 $b(t)$ 乘短和后积分。对 $m\ll Z/P$ 的有界因子用 Hölder，余下四次矩为
$$
  S_P=\sum_{m\ll Z/P}
   \left|\sum_{p\asymp P}a_y(p)e(\alpha pm)
      \int b(t){\bf1}_{t<pm\le t+D}\,dt\right|^4 .
$$
每组贡献在除以 $ZD$ 前至多 $\ll (Z/P)^{3/4}S_P^{1/4}$。展开 $S_P$ 后给定 $p_1,\ldots,p_4$，四个对 $m$ 的区间之交是一个区间。其相位 $e(\alpha jm)$ 中 $j=p_1+p_2-p_3-p_4$，和至多 $O(\min(D/P,\|j\alpha\|^{-1}))$；零分母取前项。可出现的四个积分变量的体积为 $O(ZD^3)$，因为给定 $t_1$ 后各 $t_i$ 距 $p_it_1/p_1$ 至多 $3D$。沿用原文 §3.5 第33页的均匀 Selberg 上界，每个 $|j|\le 8P$ 的四素数表示数 $\ll P^3/(\log P)^4$。它用于四个素数的线性方程，和短区间中心、$q$ 及 $X$ 无关。因此每组的归一结果至多
$$
 \frac{C}{\log P}\left(\frac1D
   \sum_{|j|\le 8P}\min(D/P,\|j\alpha\|^{-1})\right)^{1/4}.                    \tag{3}
$$
长至多 $q/2$ 的整数块在圆上的点彼此间距至少 $1/(2q)$，故括号内至多
$$
 C(P/q+1)(D/P+q\log(2q))/D\ll\Lambda^{-1/2}.
$$
此处 $q>\Lambda^{1/2}, P\ge P_1/2,\ P\le \sqrt D,\ q\le D\Lambda^{-10}$。各组的 $1/\log P$ 之和为 $O(\log\Lambda)$。取 $b$ 为短和的共轭相位就得到 $O(\Lambda^{-1/8}\log\Lambda)$，足够 (1)。[TT v2 §§3.4–3.5](https://arxiv.org/pdf/2512.01739v2#page=32)

## 主弧与非主特征

现 $q\le\Lambda^{1/2}$。令 $h=\lfloor D\Lambda^{-20}\rfloor$，把每个短段分为 $h$ 长的子段和长度小于 $h$ 的末段。在子段上 $(\alpha-a/q)n$ 的振幅至多 $h/(qQ)\ll\Lambda^{-10}$。把各子段整体移回积分域 $[Z,2Z]$，总归一误差 $O(D/Z)$；末段付 $O(\Lambda^{-20})$。在模 $q$ 的一类 $b$ 上，令 $d=(b,q), q'=q/d,\ Z'=Z/d,\ h'=h/d$，抽去 $d$，再用模 $q'$ 的乘法特征正交。由于 $d<y$，精确有 $f_u(dk)=f_u(k)$，而且类 $b/d$ 与 $q'$ 互素（$q'=1$ 也容许）。每类的归一成本至多
$$
 \frac1{d\varphi(q')}\sum_{\chi\bmod q'}\frac1{Z'h'}
 \int_{Z'}^{2Z'}\left|\sum_{s<k\le s+h'} f_u(k)\chi(k)\right|\,ds.              \tag{4}
$$
以下证明每一特征在式 (4) 的平均绝对短和至多 $O(\Lambda^{-.8})$。长度或起点改取整数只产生 $O(1/h'+1/Z')$；$\log h'=\Lambda+O(\log\Lambda)$。

**主特征。** 分别对两个实乘性函数 $a_y\chi_0,\chi_0$ 用 Matomäki–Radziwiłł 定理1，取定理参数 $\epsilon=\Lambda^{-.85}$。除去比例
$$
 O\!\left((\log h')^{1/3}\epsilon^{-2}(h')^{-\epsilon/25}
             +\epsilon^{-2}(\log Z')^{-1/50}\right)=O(\Lambda^{-2})
$$
的短段外，短长均值差 $O(\epsilon+\log\log h'/\log h')=O(\Lambda^{-.82})$。在例外段用绝对界 2。组合后的二进长均值同样小。具体地，对 $e\mid q'$ 展开 ${\bf1}_{(k,q')=1}=\sum_{e\mid(k,q')}\mu(e)$。在端点 $s=Z'/e,2Z'/e$，Hildebrand 的一元均匀公式给
$$
 \Psi(s,y)/s=\rho(u)+
 O\!\left((L+U\log(2+U))/\log X+1/s\right).
$$
当 $s<y$ 直接数全部整数，采用 $\rho(w)=1$ 于 $0\le w\le1$。当 $s\ge y$，$w=\log s/\log y\le2U$ 在 Hildebrand 的均匀域内，误差 $O(\log(2+w)/\log y)$。两种情况下均用 $|\rho(w)-\rho(u)|\le|\log(w/u)|\ll L/\log X$，其根据是 $|t\rho'(t)|\le1$。展开长均值中各项权重 $1/e$，粗取其和 $\le q'$ 也足够。[MR，定理1](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf#page=1) · [Hildebrand–Tenenbaum，式(1.8)–(1.10)](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=6)

**非主特征。** 给出对变模数统一的论证。对任意非主 $\chi\bmod q'$（可非本原），有
$$
 |L(1+\sigma+it,\chi)|\ll \log(2q')+(\log(3+|t|))^{2/3},
 \qquad 0\le\sigma\le1.                                                        \tag{5}
$$
先在 $\sigma=0, |t|\ge3$ 用 Hurwitz 公式
$L(s,\chi)=(q')^{-s}\sum_{r=1}^{q'}\chi(r)\zeta(s,r/q')$。
Ford 定理1给予每个 $0<v\le1$ 的 $|\zeta(1+it,v)-v^{-1-it}|\ll(\log|t|)^{2/3}$；首项按 $\sum_{r\le q'}1/r$ 计。负 $t$ 由共轭处理。对 $|t|\le3$，在 $q'$ 截断 Dirichlet 级数，其尾用 $|\sum_{m\le H}\chi(m)|\le q'$ 和分部求和得 $O(1)$。在 $\sigma=1$ 成立绝对界。对每个 $t_0$ 给 $L(s,\chi)$ 乘 $\exp((s-1-it_0)^2)$，在 $1\le\Re s\le2$ 用最大模原理得到 (5)；水平边趋零由特征部分和的同一界得到。此证明没有关于模数的隐常数。[Ford，定理1](https://arxiv.org/pdf/1910.08209v1#page=1)

在 (5) 取 $\sigma=1/\log Z'$。欧拉积和 Mertens 公式给
$$
 \sum_{p\le Z'}\frac{\Re(\chi(p)p^{-it})}{p}
   =\log|L(1+\sigma+it,\chi)|+O(1).
$$
素数幂次数 $\ge2$ 绝对可和；截点以下的指数权差由 $\sigma\sum_{p\le Z'}\log(p)/p=O(1)$ 控制，以上的平滑尾由 Chebyshev 和分部求和为 $O(1)$。当 $|t|\le Z'$ 时 (5) 的对数至多 $\frac23\log\log Z'+O(1)$，因为 $q'\le\Lambda^{1/2}$。把 $\chi$ 换成 $a_y\chi$ 仅在 $p>y$ 改变素数值，损失至多 $\sum_{y<p\le Z'}p^{-1}\le\log(2U)+O(1)$。故对 $g=\chi,a_y\chi$ 都有
$$
 M(g;Z'):=\inf_{|t|\le Z'}\sum_{p\le Z'}(1-\Re(g(p)p^{-it}))/p
 \ \ge\tfrac15\log\log Z'.
$$
对两函数分别用 MRT 修订版附录定理 A.1；其均方上界为
$O((1+M)e^{-M}+(\log\log h'/\log h')^2+(\log Z')^{-1/50})$。
因 $A\ge10^4,\ \Lambda\le2L,\ \log Z'\asymp L^A$，开根并用三角不等式得到所需的 $O(\Lambda^{-.8})$。[MRT v3，定理 A.1、距离(1.6)及勘误](https://arxiv.org/pdf/1503.05121v3#page=20)

在 (4) 中 $1/d\le1$，所有余类总费用至多 $q\Lambda^{-.8}\le\Lambda^{-.3}$。结合次弧和短段端点，(1)、(2) 均得证。固定截止值 $X$ 始终没有被平均或作为例外剔除。

