# 附录 G　主项核的 Fourier 估计

取 $U=\log\log x$、$e^{U/40}\le B\le e^{U/20}$、$T=\lfloor B^{0.32}\rfloor$，沿用 $F_x=g_x-(1-2\log2)$。对 012 式 (8.17) **已经因子化的那个核**，在每一实际 $x$ 上有
$$
 |Q^{\rm main}_{B,x}|\ll_A U^{-1/8}. \tag{1}
$$
这里 $Q^{\rm main}$ 确指原文式 (10.1)。允许 $1\le C_6\le U^A,\ M=\lceil C_6T\rceil,\ 0<\eta\le1$；允许 $[1/2,3]$ 上粗分割随 $x$ 改变，最短格宽 $\Delta\ge U^{-4/5}$。保留固定光滑 $\rho_0,\psi$，以及 $0\le\phi\le1,\ \operatorname{supp}\phi\subset[0,1],\ \|\phi'\|_\infty\le C U^{1/4}$。选偏差用的 $O(U^{1/100})$ 导数落在范围内。原文给 $0\le k_B\ll1$、$h_\ell=\int_{I_\ell}m(y)\rho_0(y)\,dy\ge0,\ \sum_\ell h_\ell=O(1)$。把实际非对角能量换成这个核时，所需的最短格宽及换核误差仍须另证。[012 式 (8.17)、(8.18)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=65) · [式 (10.1)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=73)

## 1　复数公平分割权可对所有 Fourier 频率一致

写 $\mathcal P\subset(B^{1000},e^{4B}]$，对任一 $\xi\in\mathbb R$ 置
$$
 G_\xi(k)=\prod_{p\in\mathcal P,\ p\mid k}\frac{1+\exp(i\xi\log p/B)}2.
$$
这是复值 1-有界乘性函数；分割一个实际站点 $S$ 时，恰好给出分割对数的条件特征函数。若 $q\le U^{1/4}$、位置区间 $J=(a,a+L]$ 满足 $T/(3U)\le L\le 2T/U,\ 0\le a\le (U^A+1)T$，定义
$$
 A_r(n;\xi)=L^{-1}\sum_{i\in J,\ i\equiv r\ (q)}F_x(n+i)G_\xi(n+i).
$$
对任一固定 $C>0$ 都有
$$
 (Tx)^{-1}\!\sum_{Tx/U\le n\le CTx}\ \sum_{r\bmod q}|A_r(n;\xi)|^2
       \ll_{A,C} U^{-9/5}. \tag{2}
$$

**短长比较。** 置 $d\mid q,\ q'=q/d,\ H=L/d$。所需二进原点 $Y$ 在 $cTx/(dU)$ 与 $C'Tx/d$ 之间，故 $\log H\asymp U,\ |\log(Y/x)|\ll_A U$。对 $f=G_\xi\chi_0,\ g_xG_\xi\chi_0$（主字符模 $q'$），Matomäki–Radziwiłł 定理 1.7 的最小化频率满足对每个固定 $A_0>0$ 有 $|t_{f,Y}|\le U^{-A_0}$。验证如下。在 $t=0$，两函数的距离平方至多 $\log B+O(\log(2q)+1)$，因为在 $\mathcal P$ 上 $\Re G_\xi(p)\ge0$，$(\sqrt x,x]$ 的素数倒数总量有界。其余比较可只取 $p\le\sqrt x,\ p\notin\mathcal P,\ p\nmid q'$。在全体 $p\le\sqrt x$，取 $\sigma=1+1/\log x$；按 012 引理 2.6 的部分求和，$\sum_{p\le\sqrt x}(1-\cos(t\log p))/p=U-\log|\zeta(\sigma+it)|+O(1)$。在 $U^{-A_0}\le |t|\le1$ 用 $\zeta$ 在 1 的简单极点，右端 $\ge U-O_{A_0}(\log U)$；在 $1\le |t|\le Y$ 用 $|\zeta(\sigma+it)|\ll(\log(3+|t|))^{3/4}$，右端 $\ge U/4-O(1)$。删去例外素数集合至多付 $2\log B+O(\log(2q))$。这两档都严格超过零频率的上界，因为 $3\log B\le3U/20<U/4$。这论证对 $\xi$ 没有截断。[012 引理 2.6 及 (2.17)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=11)

定理 1.7 取 $\delta=U^{-9/10}$ 与任一允许的正 $\rho$。例外原点比例 $\ll H^{-\delta/15}+Y^{-\delta^4/10^{16}}$ 小于 $U$ 的任一固定负幂，正常原点误差 $O(U^{-9/10})$。因 $z\in[Y,2Y]$ 且 $H\ll Y$，模型中 $(v/k)^{it_{f,Y}}=1+O(|t_{f,Y}|)$ 对 $z<v<z+H,\ Y<k\le2Y$ 一致。两个主扭曲函数故各以归一平方误差 $O(U^{-9/5})$ 比较到自己的普通长均值。[Matomäki–Radziwiłł, *Multiplicative functions in short intervals II*, 定义 1.6、定理 1.7](https://arxiv.org/pdf/2007.04290v1#page=7)

其长均值之差由附录 A 的[一元中心公式 (3)](a-scalar-and-short-averages.zh.md)定量。展开 $b_p=(\exp(i\xi\log p/B)-1)/2$，则 $|b_p|\le1$，$\sum|b_d|/d\ll B,\ \sum|b_d|\log d/d\ll B^2$。展开 $(k,q')=1$，对 $e\mid q'$ 且 $d\le x^{1/4}/q'$，在 $Y/(de)$ 和 $2Y/(de)$ 应用一元中心，余下 $d$ 用对数一阶矩。此处 $Y\gg x/U^{O(1)}$，端点均 $\ge x^{2/3}$。得到归一差
$$
 \ll_A q'(B^2+B(U+\log(2q')))/\log x=o(U^{-10})
$$
对 $\xi$ 一致。

**非主字符。** 若 $\chi\bmod q'$ 非主、阶为 $m\le q'$，对 $G_\xi\chi,\ g_xG_\xi\chi$ 均只保留上面的正常小素数。于 $|t|\le1$，对非主字符按整周期抵消，部分求和给 $|L(\sigma+it,\chi)|\ll\log(2q')$。删去例外素数后，距离平方仍 $\gg U$。于 $1\le |t|\le Y$，在正常集合逐项用 $1-\Re z\ge (1-\Re z^m)/m^2$。分子下界为 $U/4-2\log B-O(\log(2q))$，因为 $m|t|\le x^3$。故 $M(f;Y)\gg U/m^2\gg U^{1/2}$。同一论文推论 1.10(ii) 以同一 $\delta$ 给短均值平方 $O(U^{-9/5})$。[推论 1.10(ii)](https://arxiv.org/pdf/2007.04290v1#page=9)

最后对每个 $n$ 同时加总全部 $r\bmod q$，写 $r'=n+r\bmod q,\ (r',q)=d,\ n+i=dk$。因 $d$ 的素因子均小，$F_x(dk)=F_x(k),\ G_\xi(dk)=G_\xi(k)$。单位类上的字符 Parseval 给精确的系数 $1/(d^2\varphi(q'))$ 乘上对所有 $\chi\bmod q'$ 的短均值平方之和。实原点 $(n+a)/d$ 相对取整只付 $O(1/H)$。在原点平均中，变为整数 $k$ 的原点重数至多 $d$，各二进块长度总和 $\ll CTx/d$；没有 $\log x$ 或 $q$ 倍数。用 $\sum_{d\mid q}d^{-2}\le\zeta(2)$ 得 (2)。

## 2　区间特征的谱范数、间距的模数与误差

每个粗格 $I_\ell$ 长 $\Delta_\ell\ge\Delta$，以宽度 $\omega=U^{-2}$ 的光滑紧支概率核卷积 $1_{I_\ell}/\Delta_\ell$，得 $f_\ell$。由区间 Fourier 变换的直接公式和光滑核两次分部积分，
$$
 \int_{\mathbb R}|\widehat f_\ell(\xi)|\,d\xi
  \ll \Delta^{-1}(1+\log(2/\omega)).
$$
因此平滑特征 $\widetilde V_\ell(S_i(n))$ 是 $G_\xi(n+i)$ 的绝对收敛 Fourier 积分，以 Minkowski 应用 (2) 的范数仅付这个因子。Haar 单站点的原公平分割对数在 $[1/2,3]$ 每个小区间的质量 $\ll |I|+B^{-80}$，故
$$
 \mathsf E V_\ell+\mathsf E\widetilde V_\ell\ll1,\qquad
 \mathsf E|V_\ell-\widetilde V_\ell|\ll(\omega+B^{-80})/\Delta.
$$
该区间界是 012 式 (3.3) 的绝对误差版本，含端点。[012 引理 10.1 的单站点估计](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=73)

对每个非零 $j=k-i,\ |j|\le T$，所有实际站点素数 $p>B^{1000}>T$。所以在 Haar 上 $-i,-k\bmod p$ 相异，二站点状态耦合到独立两站点的总变差 $\ll\sum_{p>B^{1000}}p^{-2}\ll B^{-1000}$。对于真实整数原点，只需两条预定的余数测试。[有限五色筛的证明](c-finite-prime-product-law.zh.md)逐字适用，那里唯一使用相邻性的地方是两根不同；对长 $\gg Tx/U$ 的区间，两个模型的期望误差可小于任一固定 $U$ 负幂，且足以吸收特征的 $O(\Delta^{-2})$ 逐点界。于是实际原点平均中，$V_\ell(S_i)V_\ell(S_k)$ 和平滑版本均为 $O(1)$；将一者换成另一者，平均绝对误差 $\ll(\omega+B^{-80})/\Delta+O(U^{-10})$。各估计对 $i,k,\ell$ 一致。取 $0<n<Tx/U$ 时也可直接在这整个区间用相同检验，故这部分对能量只贡献 $O(U^{-1})$。从此用 (2) 的原点范围。

对 $j\ne0$，令 $c_2=\prod_{p>2}(1-1/(p-1)^2)$，在奇无方数上置 $v(d)=\prod_{p\mid d}(p-2)^{-1}$。直接按每个局部因子相乘得
$$
 {\mathfrak S}(|j|)=2c_2\sum_{\substack{d\ {\rm odd,\ squarefree}\\2d\mid j}}v(d).
$$
取 $D=\lfloor U^{1/5}\rfloor$。误差项非负，任何一行按 $0<|j|\le T$ 求和后除以 $T$，至多 $C\sum_{d>D}v(d)/d\ll D^{-3/4}$，因为 $\sum v(d)/d^{1/4}<\infty$。上式又给 $\sum_{d\le D}v(d)\ll\log(2D)$。借助刚证的二站点一阶乘积界、$|F_x|\le2$ 与 $\sum h_\ell=O(1)$，截长 $d$ 只付 $O(D^{-3/4})$，平滑特征只付 $O(\omega/\Delta+U^{-10})$。

分割位置成长度位于 $[T/(3U),2T/U]$ 的相邻整块。丢弃跨 $\eta T$ 或 $T$ 边界的块对。每行的两段边界间距合计长 $O(T/U+1)$；截断后的奇异级数在这些段除以 $T$ 后至多 $O(U^{-1}+\log(2D)/T)$，因为每个模数 $2d$ 命中数至多 $1+O(T/(Ud))$。式 (8.18) 的积分在固定的正 $u$ 紧区间上给 $\|w\|_\infty\ll1,\ \|\partial_\lambda w\|_\infty\ll 1+\|\phi'\|_\infty$，对全部 $0\le\lambda\le1$ 成立，代表间距替换再付 $O(U^{-3/4})$。这些误差均先用二站点的平均乘积界再求允许的间距。

对剩余每个完整块对及每个 $d\le D$，条件 $2d\mid k-i$ 等价于两个位置在同一个模 $2d$ 类，且 $2d\le U^{1/4}$ 对大 $x$ 成立。在这个模数对两块的余数向量用 Cauchy–Schwarz，然后对原点用同一不等式。由上述 Fourier 谱范数及 (2)，所得界为 $\ll \Delta^{-2}(1+\log(2/\omega))^2 U^{-9/5}$。全部允许矩形的归一面积 $\sum_{a,b} L_aL_b/(MT)\le 2+1/T$，故没有按块数或余数个数的额外费用。乘上 $\sum_{d\le D}v(d)\ll\log(2D)$，最终误差为
$$
 O_A\!\left(U^{-1}+\frac{\omega}{\Delta}
       +D^{-3/4}+U^{-3/4}
       +\Delta^{-2}(1+\log(2/\omega))^2\log(2D)\,U^{-9/5}\right)
   =O_A(U^{-1/8}).
$$
这证明 (1)。它比放大出的 $U^{-1/50}$ 小。

原图到主项核的比较见[正文](../adjacent-square-root-smooth.zh.md)与[附录 E](e-integrated-kernel.zh.md)。
