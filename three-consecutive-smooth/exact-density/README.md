# A reduction for the exact density of three consecutive square-root-smooth integers

Source attribution lXiaoSel1

Let \(P^+(n)\) denote the largest prime factor, with \(P^+(1)=1\). The problem asks whether, for every sufficiently large real cutoff \(X\), the proportion of centers \(2\le m\le\lfloor X\rfloor-1\) at which \(m-1,m,m+1\) all have largest prime factor at most \(\sqrt X\) tends to \((1-\log 2)^3\).

The note gives a paper reduction. Center each indicator by its one-point density. The three first moments and the pair moments at gaps one and two contribute \(o(1)\) by the separate one- and two-point inputs. The remaining third moment is the negative of a signed discrepancy, up to a vanishing prime-harmonic correction. The exact finite identity uses the fact that a center below \(X\) has at most one prime divisor greater than \(\sqrt X\). Thus the exact-density problem and vanishing of that discrepancy are equivalent given the stated lower-order input. The discrepancy uses the actual shifted smoothness marks at both exterior positions. Its vanishing remains open.

Three community formalization targets correspond to the finite identity, the expansion and limit step, and the passage from integer to real cutoffs. This note was AI-written and independently AI-reviewed. It has no human peer review or complete Lean formalization. It makes no novelty or priority claim.

[Chinese note with the frozen mathematical arguments](exact-square-root-triples-reduction.zh.md)
