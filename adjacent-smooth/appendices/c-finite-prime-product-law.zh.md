# 附录 C　有限小素数模型及其除数权应用

下面的容斥估计比较实际区间与独立素数坐标。局部状态保留同一素数不能同时整除相邻两数的限制。

## 双移位的有界测试转移

取大 $x$，$I$ 为至少含 $x^{2/3}$ 个整数的连续区间，$z\le\exp(C(\log x)^{1/4})$，其中 $C$ 固定。对 $p\le z$，把 $n\bmod p^2$ 记录成以下状态：$p\nmid n(n+1)$，$v_p(n)=1$，$v_p(n)\ge2$，$v_p(n+1)=1$，$v_p(n+1)\ge2$。分别记全状态在 $I$ 上的均匀分布为 $\mathsf E_I$，以及每个 $p$ 独立取模 $p^2$ 的均匀剩余、再记录同一五类状态的分布为 $\mathsf E_*$。对任意固定 $A>0$ 与任意这些状态的有界函数 $H$，有
$$
 |\mathsf E_I H-\mathsf E_*H|
 \ll_{A,C}\|H\|_\infty(\log x)^{-A}. \tag{1}
$$
常数不依赖 $I$ 起点、测试函数、所用素数子集。可只使用某一端的状态。

**证明。** 称 $p\mid n(n+1)$ 为活跃，令 $N$ 为其个数，$S=\sum_{p\le z}1/p\ll_C 1+\log\log x$。两端同素数同时被整除不可能。独立模型里，指定 $r$ 个素数均活跃的概率是 $\prod 2/p$。真实区间里每项的误差至多 $2^r/|I|$，因为这是 $2^r$ 个互斥剩余类。因而
$$
 \mathsf E_*\binom Nk\le (2eS/k)^k,\qquad
 \mathsf E_I\binom Nk\le (2eS/k)^k+(2z)^k/|I|. \tag{2}
$$
约定状态全为零时 $H_\varnothing=H(0)$。对给定完整状态，若 $T$ 为其活跃集合的任一子集，$H_T$ 表示只保留 $T$ 的实际颜色、令其他为零后的 $H$ 值。取
$$
 P_k=\sum_{\substack{S'\subset {\rm active}\\ |S'|\le k}}
           \sum_{T\subset S'}(-1)^{|S'|-|T|}H_T .
$$
当 $N\le k$ 时 $P_k=H$。当 $N>k$ 时，$|P_k|\le\|H\|_\infty 3^k\binom Nk$，用 $\binom Ni\le\binom Nk\binom ki$ 对 $i\le k$ 求和。故余项在任一模型下受 $2\|H\|_\infty3^k\mathsf E\binom Nk$ 控制。

逐个指定 $s\le k$ 个素数及其非零颜色，对应的概率差至多 $2^s/|I|$。这是因为「指数等于 1」是两个同余条件的差，「指数至少 2」是单个同余条件，各素数独立 CRT 合并后只剩格点计数的单位端点误差。每个 $s$ 元集合有 $4^s$ 种颜色，一个系数至多 $2^s\|H\|_\infty$。故
$$
 |\mathsf E_I P_k-\mathsf E_*P_k|
 \le \|H\|_\infty |I|^{-1}\sum_{s=0}^{k}\binom{\pi(z)}s16^s.
$$
取 $k=\lceil C_{A,C}(1+\log\log x)\rceil$，增大常数使 $(6eS/k)^k\le(\log x)^{-A}$。所有区间端点误差，包括 (2) 那项，均为 $\|H\|_\infty\exp(O_{A,C}((1+\log\log x)(1+(\log x)^{1/4})))/|I|=O(\|H\|_\infty x^{-1/2})$，故得 (1)。这是双移位小素数模型的有限容斥证明，未假设实际两个整数独立。

## 对 012 的两个消费者

**一、真实权的经验相关。** 每个原文 $D_B$ 是上述状态的函数；正则性只看不同素数，平方式残留由模 $p^2$ 决定。并且逐点 $D_B(w)\ll_{\rho_0,\psi} B$。实际上每个可能的平方自由系数 $a\mid w$ 仅用 $\mathcal P_B$ 中素数，式 (3.1) 的两权满足
$$
 A(a)K(w/a)\le A_0(a)K_0(w/a)
 \le B\,2^{-\omega_{\mathcal P_B}(w)} .
$$
即使某被选素数在商中仍整除，上界仍成立。求遍此 $a$ 至多 $B$。对 $c\mid w+1$ 也如此，除以式 (4.1) 中的 $B$ 得证。于是对任何 $B_i,B_j\le C'(\log x)^{1/4}$，任何固定 $A$，定义 $H_i=D_{B_i}-\mathsf E_*D_{B_i}$，有
$$
 |\langle H_i,H_j\rangle_x-\mathsf E_*(H_iH_j)|\ll_{A,C'}(\log x)^{-A}.
 \tag{3}
$$
在 (1) 提高一次固定指数吸收 $O(B_iB_j)$ 即可。故对任意数目 $K$ 的窗，两个 Gram 矩阵算子范数的差**除以 $K$** 仍是同一误差。对于有交叠的窗，式 (3) 没有把 Haar 相关置零。它把「能否在足够多的窗上取得小相关」变成了一个只含素数独立坐标、权函数完全给定的命题。

**二、正能量的 Cauchy–Schwarz 分母。** 对 $B\asymp(\log x)^{1/4}$，$K_0(m)=R^{1/2}2^{-\omega_{\mathcal P_B}(m)}$ 的上界仅为 $O(B^{1/2})$，而 $\mathsf E_*K_0=R^{1/2}\prod_{p\in\mathcal P_B}(1-1/(2p))\ll1$。这是 Mertens 素数和及 $R=B/(1000\log B)$ 的直接结果。原文每个 $c$ 满足 $e^B<c<e^{2B}$，从 $V_{B,x}$ 取非负上界时可延长到 $1\le m\ll x/(Tc)$，长度 $\asymp x/(Tc)>x^{2/3}$。据 (1) 该区间的 $K_0$ 和 $\ll x/(Tc)$，均匀于 $c$。结合原文式 (3.6)，在同一 $x,B$ 真有 $V_{B,x}\ll B/T$。若稠密选窗能保 $|I_{1,x}/B|\gg\delta$，即可在短平均参数上转换成 $I_{2,x}/(BT)\gg\delta^2$。[012 式 (3.1)、(3.6)、(4.1) 与命题 4.5](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=34)
