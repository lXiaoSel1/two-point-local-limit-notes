# The joint Dickman law for consecutive integers with a log-power error

**Manuscript date.** 2026-12-11 (UTC).

**Proof and review status.** AI-authored paper proofs with an independent paper review by a second AI. The joint proof and the short Fourier lemma also received a targeted AI check. Human peer review and formal verification remain outstanding. The proofs use the results in the cited versions below.

## English statements

Let $P^+(n)$ be the largest prime factor of an integer $n\ge2$, with $P^+(1)=1$. Let $\rho$ be the Dickman–de Bruijn function, continuous on $[0,\infty)$, equal to 1 on $[0,1]$, and satisfying $t\rho'(t)=-\rho(t-1)$ for $t>1$. All logarithms are natural, and the sums and counts below run over positive integers.

### Joint theorem

There are absolute constants $c,C>0$ and $X_0$ such that for every real $X\ge X_0$ and all real $u,v\ge1$,
$$
 \left|\frac1X\sum_{1\le n\le X}\mathbf 1_{P^+(n)\le X^{1/u}}
   \mathbf 1_{P^+(n+1)\le X^{1/v}}-\rho(u)\rho(v)\right|
 \le C(\log X)^{-c}.
$$
The error is absolute and uniform in $u,v$. The same conclusion holds with moving thresholds $n^{1/u},(n+1)^{1/v}$, and with $n^{1/u},n^{1/v}$. For $u=v=2$, the main term is $(1-\log 2)^2$. [Chinese proof](adjacent-smooth-log-power.zh.md)

### Centered short-interval Fourier lemma

Fix $A\ge10^4$ and a positive constant $C$. For sufficiently large real $X$, set $L=(\log X)^{1/A}$, $U=\log\log X$, and $e(t)=e^{2\pi i t}$. For each real $u\in[1,U]$, set $y=X^{1/u}$ and $f_u(n)=\mathbf 1_{P^+(n)\le y}-\rho(u)$. Fix a positive real $Z$ and a positive integer $D$ with $|\log(Z/X)|\le CL$ and $\tfrac12L^{0.995}\le\Lambda=\log D\le 2L$. Then
$$
 \sup_{\alpha\in\mathbb R}\frac{1}{ZD}\int_Z^{2Z}
 \left|\sum_{t<n\le t+D}f_u(n)e(\alpha n)\right|\,dt
 \ll_{A,C}\Lambda^{-1/10}.
$$
The bound is uniform in $u,Z,D$ in the stated ranges. For $Y>0$ satisfying $|\log(Y/X)|\le (C-1)L$, the prefix form is
$$
 \sup_{\alpha\in\mathbb R}\frac{1}{YD}\sum_{1\le s\le Y}
    \left|\sum_{m=1}^D f_u(s+m)e(\alpha m)\right|
 \ll_{A,C} L^{-0.09}.
$$
In both forms, $y$ and the center are determined by the same $X$ across all short intervals. [Chinese appendix and proof](appendices/centered-short-fourier.zh.md)

### Strict ordering corollary

For every sufficiently large real $X$, with $U=\log\log X$, and for either relation $\triangleleft\in\{<,>\}$, one has
$$
 \frac1X\#\{1\le n\le X:P^+(n)\triangleleft P^+(n+1)\}
   =\frac12+O(U^{-1/200}),
$$
with an absolute implied constant. The proof uses the earlier public all-parameter joint estimate, equation (1). [Chinese proof](largest-prime-factor-ordering.zh.md) · [Joint estimate used](https://github.com/lXiaoSel1/two-point-local-limit-notes/blob/db508a98838a830dfecd8c1190701c532a172b60/adjacent-smooth/adjacent-smooth-all-parameters.zh.md)

## Sources and publication status

| Source and version | Exact input |
| --- | --- |
| OpenAI, *Ordinary two-point correlations of multiplicative functions* (007, 2026), public preprint at the fixed author revision. [Pinned final PDF](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) | Part I §2.1 for the prime bands, Lemma 2.2 for retained bin mass, Lemma 3.1 for finite residue comparison, Lemma 4.2 for the rough-integer Fourier bounds, Lemmas 4.6 and 5.3 for deletion cost and the exceptional sites, and Theorem 5.4, Proposition 8.3 and equations (8.4), (8.7), (8.9)–(8.13) for the weighted matrix and block estimates. The joint proof uses these ingredients with centered smoothness labels that are invariant under the indicated small-prime dilations. |
| Tao–Teräväinen, *Quantitative correlations and some problems on prime factors of consecutive integers*, arXiv:2512.01739v2, 25 April 2026. The version cited is a preprint. [arXiv version](https://arxiv.org/abs/2512.01739v2) | §§3.4–3.5 for the minor-arc argument; in particular the four-prime Selberg upper bound on p. 33. The major-arc estimates are proved in the appendix from the inputs below. [§3.5](https://arxiv.org/html/2512.01739v2#S3.SS5) |
| Matomäki–Radziwiłł, *Multiplicative functions in short intervals*, Annals of Mathematics **183** (2016), 1015–1056, journal article. [DOI](https://doi.org/10.4007/annals.2016.183.3.6) | Theorem 1, pp. 1015–1016, with its exceptional-set bound for real-valued bounded multiplicative functions. [Publisher PDF](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf#page=2) |
| Matomäki–Radziwiłł–Tao, *An averaged form of Chowla's conjecture*, Algebra & Number Theory **9** (2015), 2167–2196, journal article. [DOI](https://doi.org/10.2140/ant.2015.9.2167) | Theorem A.1 and definition (1.6) in the authors' corrected arXiv:1503.05121v3 text, including the corrected proof of Proposition A.3. [Revised Appendix A](https://arxiv.org/pdf/1503.05121v3#page=20) |
| Kevin Ford, *Vinogradov's integral and bounds for the Riemann zeta function*, Proceedings of the London Mathematical Society **85** (2002), 565–633, journal article. [DOI](https://doi.org/10.1112/S0024611502013655) | Theorem 1, inequality (1.2), for the Hurwitz zeta function with $0<v\le1$. [Author version](https://arxiv.org/pdf/1910.08209v1#page=1) |
| Hildebrand–Tenenbaum, *Integers without large prime factors*, Journal de Théorie des Nombres de Bordeaux **5** (1993), 411–484, published survey. [DOI](https://doi.org/10.5802/jtnb.101) | The one-variable count in (1.8) on its stated range (1.9), also covered by Theorem 1.1 and (1.10). The Dickman function's properties are given in (1.5)–(1.7) and Lemma 2.5. [Published text, p. 415](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf#page=6) |
| Montgomery–Vaughan, *Multiplicative Number Theory I. Classical Theory*, Cambridge University Press, published book. [Chapter DOI](https://doi.org/10.1017/CBO9780511984400.005) | Theorem 2.7(d)–(e) for the standard Mertens reciprocal-prime sum and product estimates used in the appendix. |

## Relation to the cited results

- OpenAI's preprint *The joint Dickman law for consecutive integers* (012, 2026) gives qualitative ordinary natural density for fixed exponents $a,b\in(0,1)$ at moving thresholds $n^a,n^b$ in Theorem 1.1. Equation (11.7) gives the qualitative limit with $X^a,X^b$ fixed within the count. Corollary 1.2 gives density $1/2$ for each strict ordering. The displayed statements here give explicit errors, and the joint error holds uniformly in the exponents. [Theorem 1.1 and Corollary 1.2](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=2) · [Equation (11.7)](https://raw.githubusercontent.com/openai/math/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf#page=80)
- Tao–Teräväinen v2 Theorem 1.8, (1.15)–(1.16), gives the ordinary count with frozen thresholds and a uniform additive $O((\log x)^{-c})$ error on a common set $\mathcal X\subseteq\mathbb N$. Its complement has normalized logarithmic weight $O((\log X)^{-c})$ up to $X$. The joint theorem here is stated at every sufficiently large real cutoff. [Theorem 1.8](https://arxiv.org/html/2512.01739v2#S1.SS5)
- The earlier public all-parameter paper proves an absolute $O((\log\log X)^{-1/100})$ error for all large real cutoffs and all $u,v\ge1$. The joint theorem here uses the graph and short Fourier estimates to obtain a power of $1/\log X$ in the same absolute-error domain. The standalone ordering proof uses the public paper's equation (1). [Earlier public paper, fixed revision](https://github.com/lXiaoSel1/two-point-local-limit-notes/blob/db508a98838a830dfecd8c1190701c532a172b60/adjacent-smooth/adjacent-smooth-all-parameters.zh.md)

## Files and SHA-256

Each row binds a public proof file to the entire frozen document that was independently reviewed. The public edits insert bibliographic and review metadata, update links and adjust Markdown math delimiters. The mathematical statements and proof text are preserved.

| Public proof file | Public SHA-256 | Frozen reviewed source SHA-256 |
| --- | --- | --- |
| [Joint theorem and proof](adjacent-smooth-log-power.zh.md) | 78F563A84A1FAA7E7543F5B5A4D21ED3BB11E73DD2E4B25FDEAE4E07FB3B285D | BE74830296121B306B5338B3790AD1DC26DE6E11BE79FD0C741B9FD514B3A316 |
| [Centered short-interval Fourier lemma](appendices/centered-short-fourier.zh.md) | 8D4E6745298ED05BC45A995043B5C19DC58E9EB2174DD402B86DF28382D175BE | 62F078AA37CAA872E6C136AEF8127CDB090D90980E502E808BDF4669B78BE13B |
| [Strict ordering corollary](largest-prime-factor-ordering.zh.md) | 258BA1945C87190C4A7AC75B9994B91AC7C672F9D57DA77A74AB59F0347D26BE | 99CF9535A9E45E1D1B4DDA1D2FA02594AC2568A0E33F5133766B1397E4BE92D7 |
