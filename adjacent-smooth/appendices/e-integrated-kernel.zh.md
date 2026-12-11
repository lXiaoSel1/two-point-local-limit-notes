# 附录 E　双分割粗投影与逐尺度积分核误差

设 $U=\log\log x,\ e^{U/40}\le B\le e^{U/20},\ T=\lfloor B^{.32}\rfloor$。正则网格与容差取 012 §6.1 最末的常量；$\rho_0,\psi$ 均固定。取
$$
 C_*=\tfrac14\log U,\quad \eta=U^{-1/10},\quad C_6=U^{1/10},
 \quad \theta=U^{-7/25},\quad m_1=\lfloor U^{4/5}\rfloor,\quad
 \Delta=|I|/m_1,\quad I=[1/2,3].
$$
用固定非负光滑过渡函数，在端点宽 $O(U^{-1/100})$ 内过渡，构造 $0\le\phi\le1$，有 $\|\phi^{(k)}\|_\infty=O_k(U^{k/100})$。令 $L_{ik}$ 为 (5.8) 的独立站点潜在核，$M_{ik}$ 为 (8.17) 的因子化核。对所有所选 $B,\ s\in[0,3]$，
$$
 \frac1M\sup_{|g_i|,|h_k|\le1}
 \left|\sum_{i,k}\mathsf E[(L_{ik}-M_{ik})g_i(S_i)h_k(S_k)]\right|
 \ll U^{-1/40},\qquad M=\lceil C_6T\rceil. \tag{1}
$$
每一测试只可读本位置的站点类型。此粗分割满足[最后主核的逐尺度上界](g-fourier-main-kernel.zh.md)的宽度条件。[012 命题 7.1、8.2](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=51)

## 双分割的粗投影

取 $m_1\lceil |I| B^{11/10}/m_1\rceil$ 个细格。细格宽 $\delta_B\asymp B^{-11/10}$ 的常数绝对，粗细投影交换。式 (7.2) 对 $d\le B$ 的证明只用此宽度、共同与独占部分的 $O(B^5/P_0)$ 耦合及 (3.3)–(3.4)，故仍有 $\|U_d\|\ll1,\ \|(1-P_{\rm av})U_d\|\ll B^{-1/200}$。下证
$$
             \|(1-P_{m_1})U_1\|\ll U^{-7/200}. \tag{2}
$$

考察 $U_1U_1^*$。用独立 $\nu_{1/4}$ 乘积 $C,E_1,E_2$ 表示两次分割的共同、独占部分。引理 7.2 给耦合误差算子范数 $O(B^5/P_0)$，$P_0=B^{1000}$。在 $\log E_i/B$ 上插入开关，在 $(-\infty,\theta]$ 为 0、在 $[2\theta,\infty)$ 为 1，总变差 1，导数 $O(\theta^{-1})$。引理 7.3 给去除部分的双边 Schur 代价
$$
 O((2\theta+1/R)^{1/4}+B^{-70}+B^5/P_0),\qquad R=B/\log P_0.
$$
该式对 $0<2\theta<1/10$ 一致。对保留部分也施加原文固定上端开关，得 $f=f_{1/4,B}^{\rm cut}$。由 §3.2 中 $D_{z,B}=P_{z,B}+P'_{z,B}$ 的有限幂展开与系数界，在 $\theta\le t\le3.2$ 有 $|f_{1/4,B}^{(k)}(t)|\ll_k t^{-3/4-k}$ 对 $k=0,1$ 成立。首项为有界系数乘 $t^{-3/4}$，低阶项及导数的相对上界多一因子 $O((\log P_0)^{C_H}/(Bt))$，趋零。$Bt\ge B\theta>B^{.9}$ 在原展开范围内。乘开关后 $\|f\|_\infty\ll\theta^{-3/4},\ \|f'\|_\infty\ll\theta^{-7/4}$。(3.3) 对 $[\theta,3]$ 所有子区间的绝对误差 $O(B^{-80})$，对单调开关作 Stieltjes 分部积分只付总变差与端点。因此两个细格的乘积概率与连续截核的细格压缩仅相差 $O(B^{-70})$ 算子范数；真实每格概率不超过 1，积分主项也 $\le1+O(B^{-80})$。

连续核 $K(x',y')=\mathsf E_C[f(x'-\log C/B)f(y'-\log C/B)]$ 两坐标的一阶导数均 $\ll\theta^{-5/2}$。以每个粗矩形均值代替 $K$，点态及 Schur 范数误差都 $\ll\Delta\theta^{-5/2}$，因为 $|I|$ 固定。取 $Q=1-P_{m_1}$，两投影交换且为收缩，故
$$
 \|QU_1\|^2=\|QU_1U_1^*Q\|
 \ll (\theta+1/R)^{1/4}+\Delta\theta^{-5/2}+B^{-70}+B^5/P_0 .
$$
前两项分别为 $O(U^{-7/100})$、$O(U^{-1/10})$，得 (2)。[引理 3.2–命题 3.3](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=18) · [引理 7.2–7.3、式 (7.6)–(7.7)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=53)

## 积分比较中各项的量级

* **正则性。** 引理 8.1 在每个允许间距 $j$ 的费用为 $\ll \Sigma(j)(B^{-\kappa}+e^{-C_*/10})/T+O(B^{-998})$。引理 3.8 同时涵盖三系数矩形与剩余站点。尾部取 $s=1/10$，$.4s+(e^{-s}-1)/2<0$，对二进尾部求和保留 $e^{-C_*/10}$。有限个固定前缀违规使用依固定容差的小倾斜，得 $B^{-\kappa}$，其中的 $O(\log\log B)$ 吸收到固定正幂内。筛余项的区间长为 $e^{cB}$，含 $C_*$ 的 Markov 因子最多取 $C_*=0$ 时的值。$\sum_{j\le T}\Sigma(j)\ll T$；此步共 $O(U^{-1/40})$，只用 $\phi$ 上界。[012 (3.11)、引理 8.1](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=57)
* **大小弧和余数。** 有限阶光滑范数及 $1/\eta$ 均为 $U^{O(1)}=B^{o(1)}$。在 §8.2 每个三维光滑盒的分离 Fourier 级数中，先固定足以控制求和及 Schwartz 尾的导数阶数，再用 $\|\phi^{(k)}\|_\infty=O_k(U^{k/100})$。截掉的弧及局部系数误差 (8.5)–(8.7) 在 $O(B)$ 个盒后分别给 $T^{-1}B^{-1/4+o(1)},T^{-1}B^{-.15+o(1)},T^{-1}B^{-49.75+o(1)}$。把 $|\xi|\le B^{13}$ 扩为整线的尾由固定足够大的 Schwartz 阶数控制。对 $q\le Q_0=B^{.4}$、$d=jq\le B^{.72}$，式 (8.9) 的 Parseval 与细格振荡误差使所有分母的费用至多
$$
 U^{O(1)}\frac{1}{j}\frac{j}{\varphi(j)}
  \log(2Q_0)(B\delta_B+B^{-1/200}).
$$
这里 $U^{O(1)}$ 只来自 $T/j\le\eta^{-1}$ 和固定阶光滑范数。对 $\eta T\le j\le T$ 求和后为 $O(B^{-1/300})$，例如用 $j/\varphi(j)=B^{o(1)}$。精确余数和 (8.12) 对所有 $j,q$ 原样成立。延长到 (8.13) 的余项由 $Q_0^{-1+2\epsilon}$ 乘前述 $1/j$ 型权与固定阶光滑范数控制。取 $\epsilon=1/4$ 即足够。[原文 (8.3)–(8.14)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=59)
* **复原连续核。** 在 (8.15) 有效支持写 $v=B(x'-y')=\log(u_1/u_2),\ u_1-u_2=j/T$，则
$$
 0<v\le C,\qquad z=y'-(\log T+\log u_2)/B .
$$
后式由 $e^v-1=j/(T u_2)$ 精确给出。$m_B\rho_0$ 在这里以 $O((\log P_0)^{-1}+\log T/B)$ 一致收敛到 $m\rho_0$ 的平移前值。首项 $(\log P_0)^{1/2}C_{0,1/2}(P_0)$ 由引理 3.2 的显式 Euler 乘积与 Mertens 给相对 $O(1/\log P_0)$ 误差，各次项为 $B^{-1+o(1)}$；固定 $\rho_0$ 的紧支远离 0，两侧延零不会引入边界项。核 $B\,1_{0<x'-y'<C/B}$ 的行列积分均 $\le C$，其余乘子只需绝对值 $\ll1$。每条边用 (2) 代替两个端点函数的费用 $\ll U^{-7/200}\mathfrak S(j)/j$，不再付 $1/\eta$ 或 $\|\phi'\|_\infty$。粗格跨界条带面积 $O(m_1/B^2)$，压缩后的两个端点函数乘积 $\ll m_1$（各自 $L^2$ 范数一致有界），故额外费用 $\ll(m_1^2/B)\mathfrak S(j)/j$。连续换元恰给 (8.17)。因 $\sum_{t\le j\le 2t}\mathfrak S(j)/j=O(1)$，这部分合计
$$
 \ll (1+\log(1/\eta))\left(U^{-7/200}+U^{-1}+m_1^2/B\right)
 =O(U^{-3/100}).
$$
双倍区间上的界直接由 $\mathfrak S(j)\le j/\varphi(j)$ 及有界一阶平均得出。每个间距的有序边对至多 $2M$，与 (1) 的 $1/M$ 抵消。[012 (8.15)–(8.19)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=64)

合计得 (1)。这里的测试为预先固定的单站点函数。若测试还可看见整张采样矩阵，须再用 §9 的条件集中；实际整数平均还须把 §5 的附加根与采样核比较。
