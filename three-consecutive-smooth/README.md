# Three consecutive square-root-smooth integers at positive lower density

Source attribution: lXiaoSel1

Write \(P^+(n)\) for the greatest prime factor of \(n\), with \(P^+(1)=1\). The accompanying note gives a paper proof that there are \(c_0>0\) and \(X_0\) such that every real \(X\ge X_0\) satisfies
\[
\#\{2\le m\le\lfloor X\rfloor-1:
 P^+(m-1),\,P^+(m),\,P^+(m+1)\le\sqrt X\}\ge c_0X.
\]
The argument also gives positive ordinary lower density for three consecutive members of one weakly stable set of density \(s>1/4\) satisfying the short-interval uniform distribution condition of Tao–Teräväinen in each fixed residue class.

### Proof outline

The Tao–Teräväinen correspondence and prime-step transfer turn zero lower density into a zero average of three-term correlations. The Kronecker reduction leads to a torus with a finite cyclic coordinate. A spectrum bound and a finite bounded-incidence selection give an internal progression for each retained center. Compact-group removal then gives sets for which those selected equations have no solutions. On the connected torus, Kneser's inequality and dyadic preimage averaging force the positive supports to stay bounded away from full measure. Parseval shows that the same averages approach their positive mean, giving a contradiction.

Tao–Teräväinen's stability and uniform distribution results apply to the strictly square-root-smooth set of density \(\rho(2)=1-\log 2>1/4\). The appendix handles the prime-square boundary and the passage to the common cutoff \(\sqrt X\).

### Scope and review

The result gives positive lower density. It supplies no numerical value of \(c_0\). The exact joint density \((1-\log 2)^3\) and an error estimate remain open in the question addressed here. The proof was AI-written and received one independent AI proof review and a separate targeted challenge by another AI reviewer. It has received no human peer review and has no Lean formalization. No novelty or priority is claimed.

[Proof and strict-threshold appendix (Chinese)](square-root-positive-lower-density.zh.md)

### Acknowledgments and references

- Tao and Teräväinen, [*Value patterns of multiplicative functions and related sequences*](https://doi.org/10.1017/fms.2019.28), Theorem 2.2, Proposition 2.6, §§3.1–3.4 and §6.
- Hildebrand, [*On integer sets containing strings of consecutive integers*](https://doi.org/10.1112/S0025579300013577), Mathematika 36 (1989), 60–70.
- Candela, Szegedy and Vena, [*On linear configurations in subsets of compact abelian groups, and invariant measurable hypergraphs*](https://arxiv.org/abs/1408.6753v2), Theorem 1.3.
- Kneser, [*Summenmengen in lokalkompakten abelschen Gruppen*](https://doi.org/10.1007/BF01186598) (1956). [Modern statement for connected groups](https://arxiv.org/abs/1711.04337).
- McNamara, [*A counterexample to Hildebrand's conjecture on stable sets*](https://arxiv.org/abs/2312.08544v2).
- Dartyge, Martin and Tenenbaum, [*Polynomial values free of large prime factors*](https://doi.org/10.1023/A:1015237700066). [Author's copy](https://personal.math.ubc.ca/~gerg/papers/downloads/PVFLPF.pdf).
- Dickman, *On the frequency of numbers containing prime factors of a certain relative magnitude*, Ark. Mat. Astron. Fys. 22A (10), 1–14 (1930). [Bibliography and density theorem](https://encyclopediaofmath.org/wiki/Dickman_function).
