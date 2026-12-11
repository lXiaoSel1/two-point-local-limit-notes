# 相邻平方根光滑数的全截点定量估计

**日期。** 2026 年 12 月 11 日（UTC）。

**证明状态。** 这是一份依赖下列文献估计的纸面证明。证明由 AI 写成，并由另一 AI 独立复核。稿件未经人工同行评审，本文定理和附录尚未作 Lean 形式化。本稿的范围是固定 $u=v=2$。增长参数的情形仍待证明。

**输入及出处。**

- OpenAI 的预印本 *The joint Dickman law for consecutive integers*（2026 年 9 月 24 日） §§3–9 及 §10.1 的相关构造与估计。具体包括局部素数乘积律、筛余项、正则性与矩估计、真实核和独立站点核的构造。本文在这些输入的基础上核算固定参数下的逐截止误差。 [固定版本原文](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf) · [§3 局部估计](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=14) · [§§4–10](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=27)
- Matomäki–Radziwiłł 的 *Multiplicative functions in short intervals II*，arXiv:2007.04290v1，定义 1.6、定理 1.7 及推论 1.10(ii)，用于附录 G 的复值短区间平均。作者书目列为预印本，截至本文日期未查到期刊发表记录。附录 A 另用已发表于 *Annals of Mathematics* **183**（2016）的第一篇定理 1，以及已发表于 *Algebra & Number Theory* **9**（2015）的 Matomäki–Radziwiłł–Tao 一文附录 A.1。后者按 arXiv v3 的修订证明引用。 [MR II 版本](https://arxiv.org/abs/2007.04290v1) · [定理 1.7](https://arxiv.org/pdf/2007.04290v1#page=7) · [推论 1.10(ii)](https://arxiv.org/pdf/2007.04290v1#page=9) · [作者书目](https://users.utu.fi/ksmato/publications/) · [MR 第一篇](https://doi.org/10.4007/annals.2016.183.3.6) · [MRT 修订版附录 A](https://arxiv.org/pdf/1503.05121v3#page=20)
- 经典素数定理和 Mertens 估计，以及附录注明的概率不等式。 [Montgomery–Vaughan，第 6 章的素数定理出处](https://assets.cambridge.org/97805218/49036/excerpt/9780521849036_excerpt.pdf#page=5)

本文没有使用 Elliott 仓库的四项输入。

**定理（固定 $u=v=2$）。** 设 $P^+(1)=1,\ U=\log\log X$。引用下列纸面估计，对所有充分大的实数 $X$，
$$
 \frac1X\#\{1\le n\le X:P^+(n)\le\sqrt X,\ P^+(n+1)\le\sqrt X\}
 =(1-\log2)^2+O\big(U^{-1/100}\big). \tag{1}
$$
把两阈值改为 $\sqrt n,\sqrt{n+1}$，结论相同。输入包括 OpenAI 012 固定预印本的素数乘积局部律、筛与矩估计及其核构造，Matomäki–Radziwiłł 关于复值乘性函数的短区间比较和小均值结论，以及标准 PNT、Mertens 估计与下文的概率不等式。误差是普通计数的绝对误差，参数 $2,2$ 固定。此处没有调用 Elliott 仓库的四项形式化前提。[012 固定原文](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf) · [短区间定理 1.7、推论 1.10](https://arxiv.org/pdf/2007.04290v1#page=7)

## 同一截止值和同一套参数

记 $x=\lfloor X\rfloor$，以下置 $U=\log\log x$，最后两种 $U$ 等价。取 $g_x(k)=(-1)^{\sum_{\sqrt x<p\le x}v_p(k)},\ \mu=1-2\log2,\ F_x=g_x-\mu$，及
$$
 C(x)=\frac1x\sum_{1\le n<x}g_x(n)F_x(n+1),\qquad \delta=U^{-1/100}.
$$
因 $k\le x$ 时至多有一个 $p>\sqrt x$ 计重整除 $k$，计入边缘均值后，(1) 左边与 $(1-\log2)^2$ 的差为 $C(x)/4+O(1/\log x)$。实数端点至多单独去掉 $n=x$。[一元中心与标量恒等式](appendices/a-scalar-and-short-averages.zh.md)

若 $|C(x)|\ge2\delta$，在 $(0,1)$ 取 $0\le\phi\le1$，在 $[\delta/32,1-\delta/32]$ 等于 1，两端留宽 $\asymp\delta$ 过渡，$\operatorname{supp}\phi\subset[\delta/64,1-\delta/64]$，$\|\phi^{(k)}\|_\infty\ll_k\delta^{-k}$。因 $|g_xF_x|\le2$，被截去误差 $\le\delta/4+O(1/x)$。固定 $\rho_0,\psi$ 为两项非负非零的 $(1,2)$ 内光滑函数。正则网格及容差按原文 §6.1 固定。取
$$
 C_*=\tfrac14\log U,\quad K=\lfloor U^{9/10}\rfloor,\quad
 e^{U/40}\le B\le e^{U/20},\quad T=\lfloor B^{.32}\rfloor,\quad
 \eta=U^{-1/10},\quad C_6=U^{1/10},\quad M=\lceil C_6T\rceil .
$$
在 $\log B$ 上均分 $K$ 个间距取整。分离窗引理的预测部分 $O(U^{-1/40})$ 和鞅差 $O(U^{-9/20+(\log2)/2})$ 都是 $o(\delta)$。其证明对缩窄网格一致，因相邻比仍 $\ge\exp(cU^{1/10})$、$\log B\asymp U$。故有同一个 $B$ 使原文真实二次能量 $I_{2,x}/(BT)\ge c\delta^2$，其中 $c>0$ 独立于 $B,x$。对角量由真实平均 $J_{B,x}=O(B)$、单项 $Q_B/T=O(B^{-\sigma/2})$ 可去。于是
$$
 I_{2,x}^{\rm off}/(BT)\ge c' U^{-1/50}. \tag{2}
$$
下文上界对整个网格一致。[分离窗放大](appendices/b-separated-amplification.zh.md) · [有限去对角与自适应余数转移](appendices/d-offdiagonal-and-crt.zh.md)

## 真实整数到独立附加根

在 012 §5.1 写 $a-b=jc,\ n'=b(am+1)/c,\ n'+j=a(bm+1)/c$。原文的整数条件重排是恒等式。所有有贡献的 $a,b,c$ 都小于 $e^{4B}<\sqrt x$，每个系数的素因子都不在 $g_x$ 的变号区间。故对任意这批乘数 $d$ 同时有 $F_x(dk)=F_x(k)$。写 $u_1=a/(Tc),\ u_2=b/(Tc)$，则在紧支上 $u_1,u_2\asymp1$，且
$$
 n'/(Tx u_1)=bm/x+b/(ax),\qquad n'/(Tx u_2)=am/x+1/x .
$$
两个截断换为 $\Psi_s(u_1,u_2)$ 的费用逐项为 $O(\delta^{-1}/x)$。每块候选数 $O(B^4)$，因每个有贡献的站点至多 $(1+2\tau)\log R$ 个素数，单端子集数至多 $2^{(1+2\tau)\log R}$，且 $M=B^{.32+o(1)}$。用 (3.9) 去掉 $\phi$ 后总绝对质量仍为 $O(B^{10})$。换标及平均原点移动 $i\le M$ 后将 $(n+i)/(Tx)$ 改为 $s=n/(Tx)$，合计误差 $\ll B^{12}U^{O(1)}/x=o(U^{-10})$。非零原点正，归一原点可限在 $0\le s\le3$；为控制端点变化可略放宽该区间。

引理 5.1 的 Haar 边均值 $\ll\Sigma(j)/T$ 对每个 $0<|j|\le T$ 成立，常数只用固定支撑和光滑权上界。$\Sigma$ 有一致有界的一阶平均。实际同一上界加可忽略误差来自下方的有限转移，亦可对每条边单独应用。删去 $|j|<\eta T$ 成本 $O(\eta)$，块平均漏掉的跨边界位置比例 $\le |j|/M$，成本 $O(1/C_6)$。所以 (5.4) 与 $I_{2,x}^{\rm off}/(BT)$ 的差为 $O(U^{-1/10})$。[012 (5.1)–(5.6)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=37)

令 $\mathcal K$ 为实际根矩阵 (5.2)，$\mathcal L$ 为独立端点核 (5.8)，$\mathcal M$ 为 (8.17)。固定实 $s$，真实整数原点采样 $\|\mathcal K-\mathcal M\|_\square$ 比较到其 Haar 均值，使用已证两阶段 CRT。第一阶段逐 $p$ 查 $M<B^{2/5}$ 个站点根及其平方，第二阶段只问已读端点决定的至多 $B^5$ 个余数，包括 $p\mid ab$ 时的模 $p^2$ 查询。$\mathcal K,\mathcal M$ 的总绝对质量及关于 $s$ 的 Lipschitz 常数均 $\ll B^{10}U^{O(1)}$，前者见上及 $\max V_\ell\le\Delta^{-1}$，后者只需对两个 $\phi$ 求导或用 (8.18)。把 $s\in[0,3]$ 按 $x^{-1/12}$ 切槽；每个整槽含至少 $x^{2/3}$ 个原点，残槽直接按长度界。两阶段转移的归一误差、冻结 $s$ 及残槽合计为 $o(U^{-10})$。前段删边的非负上界用同一比较，累计项仅 $B^{O(1)}$ 个。测试含标签时使用 (5.6) 切割范数，这里无需标签独立。[有限两阶段 CRT](appendices/d-offdiagonal-and-crt.zh.md)

Haar 上的根可按 §5.4 比较。各整数差 $0<|i-k|<P_0$，独立站点与实际端点不相容或有平方的概率为 $O((M^2+M)/P_0)$。相等的不同无序候选有理根强制第三点出现指定的 $\ge Te^B$ 的平方自由除数。模 $p$ 的非恒等碰撞只可能在某个对数高 $O(B)$ 的非零整数的素因子上，倒数和为 $O(B/P_0)$。按原文依次排除异候选、第三个已占位置的强迫命中，再暂删 $p\mid abc$ 的测试（对 $p\mid ab$ 使用下一位均匀，先于去除平方事件）。余下 $p$ 的实际根类相异，逐素数组耦合的总变差 $O((M+N_{\rm cand})^2/p^2)$。对其余已占素数移除独立测试的期望成本由 $\mathsf E\sum_{p\,{\rm occupied}}1/p\le M\sum_{p>P_0}p^{-2}$ 控制。$N_{\rm cand}\le B^4$、总质量 $\le B^{10}$、$M<B^{2/5}$，故连同坏事件上的总质量一起至多 $O(B^{50}/P_0+B^{50}e^{-B})$。在独立附加根模型中，逐候选的六权并除以 $B$ 后的绝对贡献 $\le B^{-.07}$ 来自 (3.9) 的固定总数下限。条件于端点的 Bernstein 不等式，联合 $2^{2M}$ 个符号并积分尾，给归一误差
$$
 \ll \mathsf E\sqrt{B^{-.07}\sum_{i,k}\mathcal L_{ik}/M}+B^{-.07}
 \ll B^{-.035}.
$$
末步用 (5.9) 的每个类型条件均值 $\ll \Sigma(j)/T$ 及 Jensen。于是每个固定 $s$ 都有
$$
 \mathsf E_{\rm Haar}\|\mathcal K-\mathcal M\|_\square
 \le \mathsf E_{\rm indep}\|\mathcal L-\mathcal M\|_\square+O(B^{-.03}). \tag{3}
$$
这些估计的候选数、全质量及单候选上界均只用总数或前缀正则条件，不随 $C_*$ 变差。[012 (5.7)–(5.12)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=39)

## §6 的矩和 §9 的自适应采样

对固定的第一项表示，在其两个端点用 §6.1 的倾斜概率。原文区分两类第二项表示。小增补的确定性子集计数由固定网格给 $B^{.008+o(1)}$。大增补在每个计数类要满足一条模 $|j|$ 的单位类，式 (6.7) 的调和上界加熵后是
$$
 |j|^{-1} B^{\kappa_1+.04+o(1)}
 \le U^{1/10} B^{-.0471+o(1)},\qquad
 \kappa_1=1-5(1-\log2)/2=.232867\ldots .
$$
数值筛的区间长度除 $|j|$，其下界用 $|j|\le T$，与 $\eta,C_6$ 无关。上式的 $1/|j|$ 正是 $\eta$ 进入的唯一小分母；网格类与方向数固定，整数计数对只有 $O((\log B)^2)$ 个。由此全部备选的倾斜期望 $\ll B^{.009}$；此处仅需前缀及总数正则性，丢掉尾部条件只会扩大用作上界的非负计数；原文对扩大后的计数只使用前缀及总数。每个备选的五权并除 $B$ 的最大值 $\le B^{-\kappa_1+5\tau\log2+o(1)}$。以 (3.8) 估第一项并按 $j$ 加总，因 $\kappa_1-5\tau\log2>.229$，留有严格余量，得
$$
 \sup_i\sum_k\mathsf E\mathcal L_{ik}^{\,2}\ll B^{-.21},
 \qquad \sup_{i,S_i}\sum_k\mathsf E_{S_k}\mathcal L_{ik}\ll1.
$$
后式直接来自 (5.9)。两个式子都取原允许的整行，限至边界只会减少非负上界。[012 (6.2)–(6.7) 和 §6.2](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=43)

以 $m_1=\lfloor U^{4/5}\rfloor$ 均分 $I=[1/2,3]$，宽 $\Delta=|I|/m_1\ge U^{-4/5}$。在 $0\le s\le3$ 对每个固定 $s$，预先固定的单站点测试下 $\mathcal L-\mathcal M$ 的归一积分切割误差 $\beta_B\ll U^{-1/40}$。该结论使用显式切除 $\theta=U^{-7/25}$ 后的导数界，$\|(1-P_{m_1})U_1\|\ll U^{-7/200}$，以及 $\sum_{\eta T\le j\le T}\mathfrak S(j)/j\ll1+\log(1/\eta)$。正则性去除本身只花 $e^{-C_*/10}+B^{-\kappa}$。[完整积分核预算](appendices/e-integrated-kernel.zh.md)

要允许全矩阵择号，令 $E=\mathcal L-\mathcal M,\ H=\mathcal L+|\mathcal M|$。两核皆对称、零对角且只读两个端点。由 (8.17) 及 $\mathfrak S(j)\le j/\varphi(j)$ 的有界一阶、二阶均值，主项核绝对行和 $\ll\Delta^{-2}$，平方行和 $\ll\Delta^{-4}/T$。因此每个行类型的包络条件均值 $\le B^{.001}$，每行无条件平方和 $\le B^{-.209}$ 对充分大的 $x$ 成立。且 $B^{.319}\le M\le B^{.321}$。

应用有限采样引理。取行度阈值 $B^{.07}$、归一矩阵平方和阈值 $B^{-.20}$，Chebyshev、Markov 给两种坏事件概率 $O(B^{-.028})$、$O(B^{-.009})$。平均绝对行质量的二阶矩 $\le B^{.002}+B^{-.209}$，故坏事件的期望代价 $O(B^{-.0035})$。好事件上均匀抽 $m_2=\lfloor MB^{-.18}\rfloor$ 列恢复行符号，归一损失 $O(B^{-.01})$，去掉这些列及相应行再付 $O(B^{-.11})$。每个确定的子集、符号与子集类型给其余行单站点测试，条件均值 $\le\beta_B+B^{-.209/2}$。在度好集作 McShane 延拓，Hamming 常数 $4B^{.07}/M$；用 McDiarmid 偏差 $B^{-.01}$，尾 $\exp(-cMB^{-.16})$ 可同时覆盖 $\exp(O(MB^{-.18}\log B))$ 种选择。由此
$$
       \mathsf E_{\rm indep}\|E\|_\square\le \beta_B+O(B^{-.003})
                           =O(U^{-1/40}). \tag{4}
$$
此处只在固定 $s$ 下取上确界和期望，常数对 $s$ 一致；对不同 $s$ 同时构造好事件并不需要。[有限采样引理全文](appendices/f-finite-sampling.zh.md) · [012 §9](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=67)

## 最终上界与两种阈值

实际求和上，由 $|F_x|\le2$、式 (5.6)、CRT 转移、(3) 与 (4)，以 $\mathcal M$ 代替 $\mathcal K$ 的费用为 $O(U^{-1/40})$。积分长度有绝对上界；原点标签的符号可依整张矩阵。余下真实的 (10.1) 在同一组参数上满足 $O(U^{-1/8})$。具体地，公平分割端点区间的卷积平滑宽度取 $U^{-2}$，各 Fourier 特征的谱范数 $\ll\Delta^{-1}\log(2U)$。奇异级数按 $2d\mid j$ 展开，取 $d\le U^{1/5}$。模 $q=2d\le U^{1/4}$ 的所有余数向量短均值的平方和一致为 $O(U^{-9/5})$，纯模型费用 $O(U^{-9/5}\Delta^{-2}\log^3(2U))$。积权平均用两端真实剩余不同根的联合律；截去的除数尾 $O(U^{-3/20})$。这些及过渡块的费用共 $O(U^{-1/8})$。全 $\mathcal P=(B^{1000},e^{4B}]$ 用于实际端点 (3.3)。[主项核的 Fourier 预算及外部短区间定理用法](appendices/g-fourier-main-kernel.zh.md)

合并边界、根、采样及主核，得
$$
 \frac{|I_{2,x}^{\rm off}|}{BT}
 \ll U^{-1/10}+B^{-.03}+U^{-1/40}+U^{-1/8}
 =O(U^{-1/40})=o(U^{-1/50}).
$$
这与同一 $x,B$ 的 (2) 矛盾。因此 $|C(x)|<2U^{-1/100}$ 对所有充分大的整数 $x$ 成立，代回即得 (1)。

转到 $\sqrt n,\sqrt{n+1}$ 时，先丢弃 $n\le X/\log X$，损失 $O(1/\log X)$。在其余点上，任一条件发生变化，除 $n=\lfloor X\rfloor$ 的单点外，必有一个属于 $(\sqrt{X/\log X},\sqrt X]$ 的素数整除 $n$ 或 $n+1$。按素数计倍数并用 Mertens，归一差至多
$$
 2\sum_{\sqrt{X/\log X}<p\le\sqrt X}p^{-1}
      +O(\pi(\sqrt X)/X+1/\log X)
 \ll (\log\log X)/\log X=o(U^{-1/100}).
$$
故移动阈值版本有相同误差。

## 与已有结果的关系

OpenAI 012 定理 1.1 给出固定参数的全截点定性联合 Dickman 律。其 §11.3 的式 (11.7) 处理以截点为底的固定阈值，定理 1.1 以被数整数为底，两处均未给出显式速率。Tao–Teräväinen 的定理 1.8 给出冻结阈值 $x^{1/u},x^{1/v}$ 的联合计数，对所有 $u,v\ge1$ 一致的加性误差为 $O((\log x)^{-c})$，且同一好截点集的补集满足其对数测度界。文中给出在 $u,v\le c'\log_2 x/\log_3 x$ 下的相对渐近范围。本文的显式加性误差适用于每个充分大的实数截点，参数固定为 $u=v=2$。 [OpenAI 012 定理 1.1](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=2) · [OpenAI 012 式 (11.7)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=80) · [Tao–Teräväinen 定理 1.8](https://arxiv.org/html/2512.01739v2#S1.SS5)

Teräväinen 的定理 1.14 在对数加权下得到相邻光滑数的乘积律。Wang 的普通计数结果以光滑数版本的 Elliott–Halberstam 猜想为条件。Jiang–Lü–Wang 定理 1.4 对一段位移内几乎所有位移给出联合光滑计数。本文始终计相邻整数，并按普通初始区间归一化。 [Teräväinen 定理 1.14](https://arxiv.org/abs/1710.01195v2) · [Wang](https://doi.org/10.1016/j.jnt.2020.12.013) · [Jiang–Lü–Wang](https://doi.org/10.1016/j.aim.2022.108592)

## 证明附录

- [A　标量相关与带权短平均](appendices/a-scalar-and-short-averages.zh.md)
- [B　分离尺度的放大估计](appendices/b-separated-amplification.zh.md)
- [C　有限小素数模型](appendices/c-finite-prime-product-law.zh.md)
- [D　去对角与自适应余数检验](appendices/d-offdiagonal-and-crt.zh.md)
- [E　逐尺度积分核误差](appendices/e-integrated-kernel.zh.md)
- [F　可变精度的独立站点采样](appendices/f-finite-sampling.zh.md)
- [G　主项核的 Fourier 估计](appendices/g-fourier-main-kernel.zh.md)
