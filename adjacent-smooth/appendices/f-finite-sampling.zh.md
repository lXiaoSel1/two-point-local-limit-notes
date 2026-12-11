# 附录 F　可变精度的独立站点采样

这一引理从独立端点的积分截界推到整个独立站点样本的平均截界，允许块长、粗格精度和目标误差随同一截止值变化。真实整数站点转成这个独立模型，仍需第 5 节的比较。[012 第 9 节，pp. 67–72](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=67)

设 $S_i$ 为独立站点，$E_{ik}(S_i,S_k)$ 为实对称零对角核，$|E_{ik}|\le H_{ik}$，且 $H$ 非负对称。假设 $B^{0.319}\le M\le B^{0.321}$，对每个固定 $S_i$ 有 $\sum_k\mathbb E_{S_k}H_{ik}\le B^{0.001}$，每行 $\sum_k\mathbb E H_{ik}^2\le q=B^{-0.209}$。设 $\beta_B$ 是所有 $|g_i|,|h_k|\le1$ 的归一积分截上界，允许 $g_i,h_k$ 分别依赖单个站点。

则 $\mathbb E\|E\|_\square\le\beta_B+O(B^{-0.003})$，归一取 $1/M$。

令 $D_i=\sum_k H_{ik}$。条件于 $S_i$ 后方差求和，给 $\mathbb E D_i^2\le B^{0.002}+q$。度阈值 $d=B^{0.07}$ 下，条件 Chebyshev 给每行失败概率 $\le4q/d^2$，合并各行至多 $4B^{-0.028}$。对 $M^{-1}\sum E_{ik}^2\le B^{-0.20}$ 用 Markov，失败概率至多 $B^{-0.009}$。两种事件外的期望截质量由 $\mathbb E(M^{-1}\sum_i D_i)^2\le B^{0.002}+q$ 和 Cauchy–Schwarz 控制，总代价 $O(B^{-0.0035})$。

在两种好事件上取 $m=\lfloor M B^{-0.18}\rfloor$ 个列。对最优列符号抽均匀子集，不放回抽样方差与 $|r|-r\operatorname{sgn}(\widehat r)\le2|r-\widehat r|$ 给预期归一损失 $\le2\sqrt{(M/m)B^{-0.20}}=O(B^{-0.01})$。删去任何与这 $m$ 列相交的边另付 $2md/M=O(B^{-0.11})$。

固定子集及其符号，再条件于子集站点，余下站点仍独立，行测试只是自己的站点函数。对每列选列平均符号，并用独立条件方差与对称的列二阶矩，得到固定选择的条件均值 $\le\beta_B+\sqrt q$。把固定选择的截和限制到余下行度不超过 $d$ 的好集，两个好配置的 Hamming Lipschitz 常数至多 $4d/M$。McShane 延拓后夹到 $[0,\beta_B+2]$，可先把 $\beta_B$ 取与 $B^{0.001}$ 的较小值。延拓的均值升幅至多 $(\beta_B+2)4B^{-0.028}$。取偏差 $a=B^{-0.01}$，McDiarmid 给每个选择的尾界 $\exp(-cM B^{-0.16})$。候选子集和符号的对数数目 $O(M B^{-0.18}\log B)$ 小于该指数。全样本度好事件同时保证每个子集的延拓值与原值在阈值下的比较，度失败只计一次。合并抽样、删除、坏事件与条件均值四个代价，得结论。

在 $e^{U/40}\le B\le e^{U/20}$、$C_6=U^{1/10}$、$T=\lfloor B^{0.32}\rfloor$ 上，$M=\lceil C_6T\rceil$ 在所需范围。原 (8.17) 的站点特征 $|V_\ell|\le 1/|I_\ell|$，$\sum h_\ell=O(1)$；格宽下界 $\Delta\gg U^{-4/5}$ 时，主核绝对行和 $O(\Delta^{-2})$，平方行和 $O(\Delta^{-4}/T)$。若潜核的 (5.9) 和 (6.1) 保持 $B^{o(1)}$ 和 $B^{-0.21+o(1)}$，上述条件全部成立，积分截界 $\beta_B\ll U^{-1/40}$ 就给独立站点平均截误差 $O(U^{-1/40})$，严格小于反证阈值 $U^{-1/50}$。[积分截预算](e-integrated-kernel.zh.md) · [正文的行矩与采样比较](../adjacent-square-root-smooth.zh.md)

可测性与方差。这里取原文中有限的站点状态空间，McShane 延拓因此可测。可用 $|E_{ik}(S_i,S_k)|$ 本身作包络，保留两组矩上界且确保只读两个端点。逐行的 Chebyshev 概率是在条件方差对站点积分之后给出的。
