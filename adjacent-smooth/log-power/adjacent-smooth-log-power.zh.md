# 相邻光滑数的联合 Dickman 律：每个实数截止值的对数幂误差

**日期与审查状态。** 2026-12-11（UTC）。这是一份依所列文献结果推出的纸面证明。证明由 AI 写成，并由另一 AI 独立作纸面复核及针对性核查。稿件未经人工同行评审，结果尚未形式化。

**文献输入。** OpenAI 的 *Ordinary two-point correlations of multiplicative functions*（007）为预印本。本文使用固定终稿 Part I 的引理 2.2、3.1、4.2、4.6、5.3，以及定理 5.4 导出的命题 8.3 和 §§8.2–8.3 的行权界与块平均公式。解析输入见[中心化短区间傅里叶引理](appendices/centered-short-fourier.zh.md)，采用 Tao–Teräväinen 预印本 v2 §3.5 的次弧方法，以及已发表的 Matomäki–Radziwiłł 定理 1、Matomäki–Radziwiłł–Tao 定理 A.1（用 arXiv v3 修订证明）、Ford 定理 1 与 Hildebrand–Tenenbaum 定理 1.1、式 (1.8)–(1.10)。[固定 007 预印本](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) · [各输入的出处、版本和文献对照](README.md#sources-and-publication-status)

**定理。** 令 $P^+(1)=1$，$\rho$ 为 Dickman–de Bruijn 函数。存在绝对常数 $c,C>0$，对每个充分大的实数 $X$ 和所有实数 $u,v\ge1$，
$$
 \left|\frac1X\sum_{1\le n\le X}{\bf1}_{P^+(n)\le X^{1/u}}
       {\bf1}_{P^+(n+1)\le X^{1/v}}-\rho(u)\rho(v)\right|
       \le C(\log X)^{-c}.                                                        \tag{1}
$$
特别地，两个阈值同为 $\sqrt X$ 时主项为 $(1-\log2)^2$。下面给出以固定公开论文定理为输入的纸面证明。图论输入取自 OpenAI 007 预印本 Part I 的加权算子范数与删除代价；它们的原始证明在 §§3–8。单端分析用 TT 的次弧方法以及 MR、MRT、Ford 和 Hildebrand 的定理。证明不以已有的弱联合误差或 TT 的好尺度选择为前提。[007 固定原稿](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) · [短区间输入的完整证明](appendices/centered-short-fourier.zh.md)

## 1. 在同一实数 $X$ 比较

固定 $\delta=1/200$。取 007 引理3.1 容许的绝对 $A>\max(10^4,C_1+20)$，$L=(\log X)^{1/A},\ U=\log\log X$。由 007 (8.7) 固定绝对 $C_3$，再固定 $W\ge10$ 使 $e^5 C_3/\sqrt W\le e^{-1}$。置
$$
 J=\left\lfloor\frac{\delta\log L}{6W}\right\rfloor,\quad
 \eta=e^{-J},\quad K=e^{4J},\quad H_0=\exp(L^{1-\delta}).
$$
先设 $1\le u,v\le U$。令 $y=X^{1/u},z=X^{1/v}$，$f(n)={\bf1}_{P^+(n)\le y}-\rho(u)$，$g(n)={\bf1}_{P^+(n)\le z}-\rho(v)$，以及
$$
 F(T)=T^{-1}\sum_{1\le n\le T}f(n)g(n+1).
$$
即使 $T$ 改变，$f,g$ 中的阈值和中心仍取自同一个 $X$。两个标签均以 1 为绝对上界，任何只含 $p\le e^L$ 的正整数 $s$ 都满足 $f(sm)=f(m),\ g(sm)=g(m)$。这是因为 $\log y,\log z\ge \log X/U>L$。

取 007 §2 的固定 $h=l=1$。令 $Y_i=L^{1-\delta}e^{6Wi}$，将满足 $p\equiv1\bmod5$、$\log p\in[Y_{i-1},Y_i)$ 的素数组成第 $i$ 档。$d$ 每档选一素数相乘，故 $\log d<2L$。$q$ 是不在上述同余类且不超过 $e^L$ 的素数的平方自由积；写 $w_q=4^{\omega(q)}$，$S=\sum_q w_q/q$，$V_i=\sum_{p\text{ 在第 }i\text{ 档}}p^{-1}\in[W,2W]$，$V_*=\prod_i V_i$。第 $j$ 格 $\mathcal S_j$ 满足 $j\ge0,\ j\eta\le100L,\ \omega(q)\le100\log L,\ j\eta\le\log(qd)<(j+1)\eta$。$T_j=Xe^{j\eta}$，格数 $O(L/\eta)$，由原引理2.2，
$$
 \tfrac12 SV_*\le S_0:=\sum_j\sum_{\mathcal S_j}w_q/(qd)\le SV_* .              \tag{2}
$$
这里每格的实际权重保留在算子中，因而无需假设算术周期标签在等权格上的分布。[007 §2，含引理 2.2](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf#page=8)

定义
$$
 C_j=\frac1{T_j}\sum_{n\le T_j}\sum_{(d,q)\in\mathcal S_j}
 w_q{\bf1}_{q\mid n}\prod_{p\mid d}({\bf1}_{p\mid n}-1/p)\,f(n)g(n+qd).
                                                                            \tag{3}
$$
以下整数和均从 1 开始。展开后保留所有整除条件的项，因 $(q,d)=1$ 令 $n=qdm$，恰为 $\frac{w_q}{qd}F(T_j/(qd))$。有 $Xe^{-\eta}<T_j/(qd)\le X$，故它与 $\frac{w_q}{qd}F(X)$ 相差 $O(\frac{w_q}{qd}(\eta+X^{-1}))$，包括非整端点。

## 2. 每个部分中心项的代价

令 $I\ne\varnothing$ 为展开中以 $-1/p$ 替代整除指标的档。写 $d=d'r$，$r$ 取自 $I$。固定 $q,d',j$，令 $Y=T_j/(qd')$；式 (3) 对应项在抽出符号及 $w_q/(qd')$ 后是
$$
 Y^{-1}\sum_{k\le Y}\sum_{r\in\mathcal Z}r^{-1} f(k)g(k+r).                    \tag{4}
$$
这再次用到了两个冻结标签对 $qd'$ 倍乘的不变性。允许的 $r$ 位于对数宽 $\eta$ 的区间，用至多两个倍长格 $[D,2D)$ 切分。每一 $r$ 只出现一次，$P^-(r)\ge H_0,\ H_0/2\le D\le e^{2L}$，且 $|\log(Y/X)|\le 102L$。令 $B(\alpha)=\sum_{r\in\mathcal Z}e(r\alpha)/r$，$e(t)=e^{2\pi i t}$。007 引理4.2 对任意此类子集给
$$
   \|B\|_\infty\ll L^{-.99},\qquad \int_0^1|B|^4\ll D^{-1}L^{-3.96}.            \tag{5}
$$
每个起点 $s$ 取 $F_s(\alpha)=\sum_{m=1}^D f(s+m)e(\alpha m)$，
$G_s(\alpha)=\sum_{a=1}^{3D}g(s+a)e(-\alpha a)$。
对 $k$ 平移 $1,\ldots,D$ 并求平均，(4) 等于
$(YD)^{-1}\sum_{s\le Y}\int B F_sG_s+O(D/Y)$；改变的端点不超过 $2D$ 个，每个 $r$ 以 $1/r$ 收费。由短傅里叶引理 (2)，对**固定** $\alpha$，有 $\sum_{s\le Y}|F_s(\alpha)|\ll YD L^{-.09}$。这正是积分所需的次序。[短傅里叶引理](appendices/centered-short-fourier.zh.md) · [007 §4 的精确图边权及粗移位引理](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf#page=13)

设 $a=1.005$。在 $|B|\le L^{-a}$ 用 $\int |F_sG_s|\le\sqrt{3}D$。余下的弧测度由 (5) 至多 $O(D^{-1}L^{4a-3.96})=O(D^{-1}L^{.06})$。在该弧用 (5)、$|G_s|\le3D$ 及上述 $F_s$ 的均值，总贡献 $O(L^{.06-.99-.09})=O(L^{-1.02})$。于是 (4) 为 $O(L^{-1.005})$。对固定 $I,j$，抽出的权总和 $\le S\prod_{i\notin I}V_i\le SV_*$。全部格和所有非空 $I$ 的费用为 $O(SV_* 2^J\eta^{-1} L^{-.005})$。由此
$$
 \left|\sum_j C_j-S_0F(X)\right|
 \ll SV_*\big(\eta+X^{-1}+2^J\eta^{-1} L^{-.005}\big).                       \tag{6}
$$

## 3. 截取向前的边并估计保留部分

用 007 引理4.6 原样施加两端的删除条件，得 $C_j^\circ$。该引理用绝对权估计被删的边，在其证明第一步即去掉 $\lambda$ 和同余指标。因此 (3) 的两个有界标签亦满足
$$
 \sum_j|C_j-C_j^\circ|\ll SV_*\,2^J(K^{-1}+L^{-100}+e^{-2WJ}).                 \tag{7}
$$
令 $M=\lceil e^{103L}\rceil,\ N=\lfloor T_j\rfloor$，按 007 §8.3 在 $0\le t<N$ 对块 $\{t+1,\ldots,t+M\}$ 作平均。记 $H=E(\sum_d A_d)E$ 为该格该块的原对称矩阵，$E$ 为原删除投影。在原命题8.3的好起点上，
$$
             \|H\|_{2\to2}\le K(C_3\sqrt W)^J .
$$
其余起点比例至多 $e^{-2\lfloor L\rfloor}$。这里应用原矩阵与原有界性结论，矩阵的定义没有顶点标签 $f,g$。[007 §§5–8，命题8.3及式(8.4)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf#page=41)

全部非零边的正位移满足 $s_j\le n'-n\le 2s_j,\ s_j=e^{j\eta}$，反向为负。取固定实函数 $\phi\in C_c^\infty((1/2,3))$ 在 $[1,2]$ 恒为 1。令 $H^+_{nn'}=\phi((n'-n)/s_j)H_{nn'}$，恰好保留向前的边。令 $D_t$ 为对角元 $e(tn)$ 的酉矩阵，由傅里叶反演
$$
 H^+=\int_{\mathbb R}\widehat\phi(\xi)D_{\xi/s_j}^*HD_{\xi/s_j}\,d\xi,
 \qquad \|H^+\|\le\|\widehat\phi\|_1\|H\|.
$$
这一绝对常数每格只付一次。令 $w(n)=5^{\omega_Q(n)}$，取向量
$\sqrt{w(n)}{\bf1}_{\omega_Q(n)\le400\log L}f(n)$ 以及换 $f$ 为 $g$ 的同类向量；原矩阵内已有 $E$。按原式 (8.9)，两向量各自平方范数在块起点上的均值至多 $2MS$。双线性形式在好起点的绝对值均值由 Cauchy 至多 $O(MSK(C_3\sqrt W)^J)$。在坏起点使用原式 (8.4)、(8.10) 的逐项绝对行估计；取向前的子集只减小逐项绝对和。其原上界 $2KM5^{400\log L}(8W)^J$ 乘以坏起点比例，再除以 $LM$，为 $O(e^{-L})$。

向前矩阵元同测试向量作用后给 (3) 中相应保留项的 $L$ 倍，双向式 (8.11) 的 $2LMN$ 在这里换成 $LMN$。一条 $n\to n+r$ 边所在块数严格为
$$
 m_N(n,r)=[\min(N-1,n-1)-\max(0,n+r-M)+1]_+ .
$$
当 $M\le n\le N$ 时等于 $M-r$。下端与超过 $N$ 的额外格点数合计至多 $2M$，且 $r\le R_L=e^{100L+1}$。按原式 (8.13) 的单方向行估计，归一化后边界误差至多
$$
 O\!\left(D_L(R_L/M+M/N+1/T_j)\right)=O(e^{-L}),\qquad
 D_L=K5^{400\log L}(8W)^J/L .
$$
由此，保留部分每格满足
$$
             |C_j^\circ|\ll SK(C_3\sqrt W)^J/L+e^{-L}.                          \tag{8}
$$
这一步同时处理不同阈值 $u,v$、两个实端点以及靠近块边界的长边；没有把向前与向后两个不同的关联平均后当作原关联。

## 4. 指数、边缘与大参数

以 (2) 除 (6)–(8)，用 $V_*\ge W^J$ 和格数上界，得
$$
 |F(X)|\ll
 \eta+X^{-1} +2^J\eta^{-1}L^{-.005}
 +2^J(K^{-1}+L^{-100}+e^{-2WJ})
 +K\eta^{-1}(C_3/\sqrt W)^J+O(e^{-L/2}).                                      \tag{9}
$$
由 $(2+\log2)\delta/(6W)<.005$ 及 $W$ 的选择，各费用 $\ll e^{-J}$。因此可取绝对的 $c=\delta/(6WA)>0$。在 $1\le u,v\le U$，Hildebrand 一元公式给予各段首均值 $\rho(u)+O(U\log(2+U)/\log X)$ 及对应的 $\rho(v)$。平移一个整数仅改 $O(1/X)$，实数端点的 $\lfloor X\rfloor/X$ 同理。展开 $f(n)g(n+1)$ 即得 (1)。

若 $u>U$ 或 $v>U$，原联合计数非负且至多该端单边在阈值 $X^{1/U}$ 的计数，平移端多计至多一个整数。其比值至多 $\rho(U)+O(U\log(2+U)/\log X+X^{-1})$。由 $t\rho(t)=\int_{t-1}^t\rho(s)\,ds$ 及单调性，$\rho(U)\le1/\lfloor U\rfloor!\ll e^{-2U}$。目标主项也至多 $\rho(U)$。这完成 (1)，包括阈值低于 2 的情形。[一元均匀域与 Dickman 函数](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=6)

**随各整数移动的阈值。** 若分别使用 $n^{1/u},(n+1)^{1/v}$，或共用 $n$ 计算两个阈值，同样获得 (1) 的误差。丢掉 $n<X/(\log X)^2$ 和 $n=\lfloor X\rfloor$，费用为 $O((\log X)^{-2}+X^{-1})$。余下两参数幂的底数均在 $[X^{1-\xi},X]$，$\xi=2U/\log X$。从下以上用固定参数 $(u/(1-\xi),v/(1-\xi))$ 和 $(u,v)$ 的计数夹住，两个 Dickman 乘积的差至多 $2|\log(1-\xi)|$，由 $|t\rho'(t)|\le1$ 且连续得到。常数对所有 $u,v$ 一致。平方根的固定与移动两种口径均为此推论的特例。

**对照与验证范围。** TT 定理1.8 给好尺度的更具体比较；OpenAI 012 定理1.1、§11 给固定参数普通自然密度。本文用 TT §§3.4–3.6 的单端原理作定量证明，并在 007 的短乘法格内比较每一个 $X$。没有假定 007 定理1.1 的 Liouville 标签可任意更换，也没有将对数密度一的结论应用于一个指定截点。以上为可独立复核的纸面推导，归档时未作 Lean 形式化。[TT v2 定理1.8](https://arxiv.org/html/2512.01739v2#S1) · [OpenAI 012 固定版](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf) · [已公开的双对数误差版本](https://github.com/lXiaoSel1/two-point-local-limit-notes/blob/db508a98838a830dfecd8c1190701c532a172b60/adjacent-smooth/adjacent-smooth-all-parameters.zh.md)

