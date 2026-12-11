# 三个连续平方根光滑数的精确比例化归

来源署名 lXiaoSel1

这份稿件说明怎样把三连数的精确比例问题化为一个带符号的大素数离差估计。目标比例是 \((1-\log 2)^3\)，约为 2.8892848%。离差估计仍待证明。下面保留已冻结的工具规格、等价推导和实数截止说明。

论文由 AI 撰写，数学化归经过独立 AI 复核，未经人工同行评审，尚无完整的 Lean 形式化，且不主张首创。

## 工具规格

取任意实数 \(X\ge 9\)，\(N=\lfloor X\rfloor\)，\(s=1-\log2\)，\(f(m)=1_{P^+(m)\le\sqrt X}-s\)。在 \(I=[2,N-1]\cap\mathbb Z\) 上记 \(B(m)=f(m-1)f(m+1)\)。对每个 \(\sqrt X<p\le X\) 的素数定义
\[
 V_p(B)=X^{-1}\sum_{m\in I}(p1_{p\mid m}-1)B(m).
\]
**唯一待证估计**是对每个 \(\epsilon>0\) 有 \(X_0(\epsilon)\)，使所有实 \(X\ge X_0\) 满足
\[
 \left|\sum_{\sqrt X<p\le X} V_p(B)/p\right|\le\epsilon. \tag{T}
\]
每个中点至多含一个这样的素数，故中心三点均值恰为 \(-\sum_pV_p(B)/p+(\log2-\sum_p1/p)X^{-1}\sum_I B\)。素数倒数和误差 \(O(1/\log X)\)。展开三个指标，其余项由已核固定步长 1、2 的二点律和一元均值给出。因此 (T) 足以给每个实截止的三点密度 \(s^3\)。若右侧为 \(O((\log X)^{-c})\)，最终指数取它、一元和二点指数中的最小者。

## 精确比例与有符号离差的等价

约定 \(P^+(1)=1\)。给实数 \(X\ge9\)，取 \(I_X=\{2,\ldots,\lfloor X\rfloor-1\}\)，\(A_X(n)=1_{P^+(n)\le\sqrt X}\)，\(f_X=A_X-s\)，\(B_X(m)=f_X(m-1)f_X(m+1)\)。原题用 \(1\le n\le X\) 作起点，与上述取中心口径至多差两项。定义
\[
 \mathcal D(X)=\frac1X\sum_{\sqrt X<p\le X\atop p\ {\rm prime}}\ \sum_{m\in I_X}
       (1_{p\mid m}-1/p)B_X(m).
\]
**工具规格 (T)** 是 \(\forall\epsilon>0\ \exists X_0\ \forall X\in\mathbb R,\ X\ge X_0:\ |\mathcal D(X)|\le\epsilon\)。强版本把右端换成 \(C(\log X)^{-c}\)，其中 \(c,C>0\) 与截止无关。中心最多被一颗 \(p>\sqrt X\) 整除，故
\[
 X^{-1}\sum_{m\in I_X} f_X(m)B_X(m)
 =-\mathcal D(X)
  +\Big(\log2-\sum_{\sqrt X<p\le X}1/p\Big)X^{-1}\sum_{I_X}B_X.
\]
括号为 \(O(1/\log X)\)。将三个 \(A_X=s+f_X\) 相乘，线性项和固定间距 1、2 的二次项均已有对数幂节省。因此给出 \(s^3+o(1)\) 与 (T) 等价。若证明强规格，最后取单点、两点、(T) 三类指数里的最小值。固定步长二沿用两点论证的固定仿射参数，原文已逐项核查。取每颗素数的绝对值或取平方在 (T) 中均非必要。

## 实数与整数截止的接线

素数平方是整数，两个计数分子恰好相等。归一化乘 \(N/X\to1\)。从三连起点改为内部中心只动至多两项。

## 参考依据

一、二点输入的来源及范围见固定版本的二点稿和 OpenAI 原始材料。三个整数的精确联合比例仍需要正文的真实外端标记离差估计。

- [相邻光滑数二点稿，固定版本 837e5e83](https://github.com/lXiaoSel1/two-point-local-limit-notes/blob/837e5e83df945c3482b7fef15a958e745d8a3cef/adjacent-smooth/log-power/adjacent-smooth-log-power.zh.md)
- [OpenAI 原始数学材料，固定版本 231fff3d](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68)
