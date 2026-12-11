# 附录 B　在同一截止值上保留偏差的放大估计

设 $U=\log\log x$。对 012 式 (4.1) 的真实非负权，固定网格、容差及两个光滑权 $\rho_0,\psi$，取 $C_*=\tfrac14\log U$。存在一组
$$
  (\log x)^{1/8}\le B_1<\cdots<B_K\le(\log x)^{1/4},
  \qquad K=\lfloor U^{9/10}\rfloor ,
$$
使所有 $|h|\le2$ 共同满足
$$
 \left|\frac1K\sum_{j=1}^K\langle h,D_{B_j}\rangle_x
       -\left(\frac1K\sum_{j=1}^Kd_j\right)\langle h,1\rangle_x\right|
       \ll U^{-1/40},\qquad d_j=\mathsf E_*D_{B_j}\ge d_0>0 .
 \tag{1}
$$
内积是 $[1,x]$ 的归一均值，$\mathsf E_*$ 是均匀的 profinite 整数；绝对常数以外的依赖限于固定权及原文固定网格、容差。取正文的有符号光滑截断 $h=\phi(n/x)g_x(n)F_x(n+1)$：若 $|C(x)|\ge 2U^{-1/100}$，则某个 $B_j$ 的 $|I_{1,x}|/B_j\gg U^{-1/100}$，因而真实**总**能量 $I_{2,x}/(B_jT_j)\gg U^{-1/50}$。这是 012 §§2.6、4.5–4.6 在这个固定参数点的一项有限尺度替代。去对角与能量上界分别见正文及后续附录。[原权和能量定义，012 §§4.1、4.5–4.6](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=26)

## 一　较高素数给单位宽窗口的真实条件密度

写 $D_B^0$ 为同时删除四项正则性指标的 (4.1)，其余保持。无论是否正则，平方因子例外以外均有
$$
 D_B^0=B\,\mathsf E_{\rm split}
  \rho_0\big(\log c/B\big)\,\psi\big(a/(Tc)\big).
 \tag{2}
$$
这是在给定一个 Haar 整数 $w$ 之后，对每端实际整除它或其邻数的带内素数独立掷公平硬币产生 $a,c$。所有 $p\in(B^{1000},e^{4B}]$。某素数的平方整除两端之一的概率之和 $\ll B^{-1000}$；真实 $D_B^0$ 和 (2) 各自逐点 $\ll B$。因此在下列条件期望的 $L^1$ 估计中可支付 $O(B^{-999})$ 改用 (2)。[截断与逐点界](c-finite-prime-product-law.zh.md) · [012 引理 4.2](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=28)

令 $(\log B)^5\le W\le B/16$，$\mathcal F_W$ 记录 $p\le e^W$ 的实际两端状态。对较低素数的分割，记 $\alpha=\log a_{\rm lo},\ \gamma=\log c_{\rm lo}$。共同平均下
$$
 \mathsf E(\alpha+\gamma)\ll W,\qquad
 \mathsf E\exp((\alpha+\gamma)/W)\ll1 .
 \tag{3}
$$
因在每个 $p$ 两端至多一处被选为系数，总概率 $1/p$，且 $e^{t/W}-1\ll t/W$ 对 $0\le t\le W$，乘积的对数由 $\sum_{p\le e^W}(\log p)/(pW)\ll1$ 控制。

对 $e^W<p\le e^{4B}$ 的较高素数，两个系数选择各有概率 $1/(2p)$，同素数不能同时选。替换为两列独立的 Bernoulli$(1/(2p))$ 需总变差 $O(\sum_{p>e^W}p^{-2})\ll e^{-W}$。再以同均值的独立 Poisson 变量替换每列的选取计数，同样只付 $O(e^{-W})$。两列的对数和因此可由两个独立的连续 Poisson 点过程近似，连续强度为 $\theta\,dt/t$ 于 $W<t\le4B$，$\theta=1/2$。

下面核宽度只有 1 的精度。对固定 $D>0$ 把这段对数区间划成宽度 $\le B^{-D}$ 的小段，共 $O(B^{D+1})$ 个。由有经典误差的素数定理分部求和，
$\sum_{p\le e^t}1/p=\log t+c+O(e^{-c'\sqrt t})$。每段两种 Poisson 强度之差因此 $O(e^{-c'\sqrt W})$。可用共同的较小强度耦合两种计数，任一段计数不同的概率 $\ll B^{D+1}e^{-c'\sqrt W}$，比每个固定 $B$ 的负幂小。若全相同，按段配对，两个对数和的差至多 $B^{-D}$ 乘总点数，后者期望 $O(\log B)$。原被测函数 $\rho_0((\gamma+C)/B)\psi(e^{A+\alpha-C-\gamma}/T)$ 在两物理对数 $A,C$ 中一致有界且 Lipschitz，因 $s\mapsto\psi(e^s)$ 光滑紧支。故在 (2) 外因子 $B$ 下，取 $D=14$ 后总误差 $O(B^{-10})$，对两个低位平移一致。[经典 PNT 误差的陈述与原始出处](https://assets.cambridge.org/97805218/49036/excerpt/9780521849036_excerpt.pdf#page=5)

把高位对数除以 $B$，得到强度 $\theta\,ds/s$ 于 $[\epsilon,4]$ 的全部点之和，$\epsilon=W/B$。令其分布函数为 $F_\epsilon$，除开零原子外的密度为 $f_\epsilon$。对任意测试函数 $k$，按和中的每个点展开，Poisson 加一点公式（亦可直接按 Poisson 点数逐项求和）给
$$
 \mathsf E[S k(S)]=\theta\int_\epsilon^4\mathsf E[k(S+t)]\,dt .
$$
故在 $\epsilon<s<4$，可取 $f_\epsilon(s)=\theta F_\epsilon(s-\epsilon)/s$；在任何远离 0、4 的固定紧区间，这些密度有统一上界。补上 $0<t<\epsilon$ 的独立点，其总和均值仅 $\theta\epsilon$。所得 $F_0$ 同样有 $f_0(s)=\theta F_0(s)/s$，在相同紧区间光滑。对其中的 $s$，用均值界把补点总和大于该区间到 0 距离一半的概率界为 $O(\epsilon)$，其余用 $F_\epsilon$ 的一致局部 Lipschitz 界。得到 $F_\epsilon(s)=F_0(s)+O(\epsilon)$，继而
$$
 f_\epsilon(s)=f_0(s)+O(\epsilon)
 \quad\text{在任一这样的紧区间上一致。} \tag{4}
$$
极限分布正半轴的密度满足上式，且 $F_0(s)>0$：排除一半以上的大点有正概率，剩余足够小的点以 Markov 保其和小于 $s$。这也给下式常数的正性。

若 $\alpha+\gamma\le B/8$，换变量 $s=(C+\gamma)/B,\ t=A+\alpha-C-\gamma-\log T$，两个高位密度的实参均落在 $(0,4)$ 的固定紧子区间。雅可比 $ds\,dt/B$ 正好消掉 (2) 的 $B$。连续条件期望成为
$$
 \iint \rho_0(s)\psi(e^t)\,
 f_\epsilon(s-\gamma/B)
 f_\epsilon(s-\alpha/B+(\log T+t)/B)\,ds\,dt.
$$
由 (4) 和 $f_0$ 在该区间的光滑性，此式与
$$
 d_*=\int\rho_0(s) f_0(s)^2\,ds\int\psi(e^t)\,dt>0
$$
相差 $O((W+\alpha+\gamma+\log B)/B)$。对另一事件用逐点 $O(B)$ 与 (3) 的指数尾。对 $\mathcal F_W$ 条件期望再取 $L^1$ 即得
$$
 \big\|\mathsf E_*(D_B^0\mid\mathcal F_W)-d_*\big\|_1
 \ll W/B+\log B/B+B e^{-B/(8W)}+B^{-10}. \tag{5}
$$
所以这里的 $O(W)$ 的共用低位平移对未经平均的宽 1 条件确实很大，对已平均的高位同一条件只付 (5)。

## 二　原文正则性与实际 $C_*$ 依赖

置 $\eta_B=\mathsf E_*(D_B^0-D_B)$。对固定原文网格与容差，012 引理 3.8、§4.4 的单次分割和两次分割证明分别给
$$
 0\le \eta_B\ll B^{-\kappa}+e^{-C_*/10},
 \qquad \mathsf E_*D_B^2\ll 1+2^{4C_*},
 \tag{6}
$$
其中 $\kappa>0$ 取决于固定容差，与 $C_*\ge0$ 无关。为使这些量可随 $x$ 使用，具体依赖如下。

* 引理 3.8 对有限网格的每个前缀违规，用一个依容差选择的固定小倾斜 $s>0$，节省 $B^{-\kappa}$；Mertens 的 $O(\log\log B)$ 在固定正幂中吸收。对尾部不足的事件，使用负倾斜 $s=1/10$。加权素数的局部权 $e^{-s}/2$ 仍在 $[0,1]$。Markov 的指数为 $-sC_*+[0.4s+(e^{-s}-1)/2]\log(B/Y)+O(1)$，方括号严格小于零。对二进 $Y$ 的几何和有界。独立 Bernoulli 情形相同，排除系数所用素数的误差由原文一致处理。单系数及独立双系数的筛余项是区间长度的负幂，归一化只付 $B$ 的固定幂。$C_*$ 出现于非正指数 $-sC_*$，不增加余项。在 §4.4 用 $O(B)$ 个系数盒、每盒的调和因子、外 $B$ 抵消，得到 (6) 的第一式；原文的平方例外耦合付 $O(B^8/B^{1000})$，可并入正幂。这里不需要把未给速率的无截断主项极限拿来作为误差项。
* §4.4 的两次分割以最大改变尺度 $Y$ 计。保留四个尾部后，不改变高素数分配的代价至多 $2^{4C_*}(Y/B)^{1.6\log2}$。引理 4.3 再给固定对数宽度条件 $O(1/Y)$，其中常数独立于 $C_*$。因 $1.6\log2>1$，对 $Y$ 的和 $\ll 2^{4C_*}/B$；完全不变一项 $\ll 2^{4C_*}R^{-1.6\log2}$ 也在此界内。还要乘第一次命中概率 $O(1/B)$、最后乘 $B^2$，并付不依赖 $C_*$ 的小平方耦合误差。这给 (6) 第二式。[012 引理 3.8 负倾斜及筛余项](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=25) · [单分割损失与两分割中 $2^{4C_*}$ 的来源](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=30)

## 三　不同对数尺度的鞅差与整数转移

令 $B_0=\lceil e^{U/8}\rceil$ 只用作起始滤过，取 $B_j=\lfloor\exp(U/8+jU/(8K))\rfloor$，$1\le j\le K$；$\mathcal F_j$ 显露全部 $p\le e^{4B_j}$ 的状态。将 (5) 用于 $W=4B_{j-1}$，有 $W/B_j\ll e^{-U/(8K)}$，而 $U/K\asymp U^{1/10}$。式 (5) 全部误差比 $U$ 的每个固定负幂小。由 (6) 与条件期望的 $L^1$ 收缩性，
$$
 \big\|\mathsf E_*(D_{B_j}\mid\mathcal F_{j-1})-d_j\big\|_1
 \ll U^{-1/40},\qquad d_j=d_*+O(U^{-1/40}).
$$
这里 $D_{B_j}$ 可测于 $\mathcal F_j$，即使两个权共享大量素数也成立。令 $Z_j=D_{B_j}-\mathsf E_*(D_{B_j}\mid\mathcal F_{j-1})$，不同 $Z_j$ 正交。因此
$$
 \left\|K^{-1}\sum_j Z_j\right\|_1
 \le K^{-1}\bigg(\sum_j\mathsf E_*D_{B_j}^2\bigg)^{1/2}
 \ll K^{-1/2}(1+2^{2C_*})
 \ll U^{-9/20+(\log2)/2}.
$$
末项约 $U^{-0.1034}$。加上可预测部分的 $L^1$ 误差即得
$\mathsf E_*|K^{-1}\sum_j(D_{B_j}-d_j)|\ll U^{-1/40}$。
这一步只要求平均权接近常数的**一阶绝对矩**，避开了同量级窗格拉姆谱范数的障碍。对上述绝对值使用已证的[双移位小素数有界测试转移](c-finite-prime-product-law.zh.md)，其逐点上界 $O(B_{\max})$、最大素数 $\le e^{4B_{\max}}$，故在 $[1,x]$ 上仍有同一估计。再乘 $|h|\le2$ 即得 (1)；从未对含大素数的 $h$ 本身作独立模型替换。

对所有所用 $B_j$，附录 A 一元引理中的 $B^{3/2}/\log x\ll(\log x)^{-5/8}$，且 $\log T_j\asymp U$；原来的 $O_{\rm fixed}(U^{-1/10})$ 短平均证明一致有效。正能量分母 $V_{B_j,x}\ll B_j/T_j$ 由同一有限状态转移给出。
