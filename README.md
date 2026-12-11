# Two conditional local limit theorems

Dated 11 December 2026 (UTC). Both proofs were written by AI and independently reviewed by another AI. The manuscripts have received no human peer review and the two results have no accompanying Lean formalization. Both assume ModFiveThetaInput, ColemanVKPrimeSumInput, MRTShortExponentialInput and OpenAI007WordwiseTraceAndCutInput at the [specified upstream revision](https://github.com/Visio-Vanitas/all-scales-eps-elliott/blob/54ddb4109cf324e2c24b20917504e958e889082c/lean/AllScalesEPSElliott/LiteratureInputs.lean#L23-L135). Each manuscript gives the source and status of each input.

## Adjacent divisor ratios

Assume the four inputs above. Let $\tau(n)$ be the number of positive divisors of $n$, and let $o(t)=t/2^{\nu_2(t)}$ for positive integers $t$. Fix coprime positive odd integers $a,b$ and put $U=\log\log X$. There is a constant $c_{\tau,a/b}>0$, equal to the natural density of $b\,o(\tau(n+1))=a\,o(\tau(n))$, such that, for every sufficiently large real $X$, uniformly in all $m\in\mathbb Z$, the ordinary normalized count $X^{-1}\#\{1\le n\le X:\tau(n+1)/\tau(n)=2^m a/b\}$ equals $c_{\tau,a/b}e^{-m^2/(4U)}/(2\sqrt{\pi U})+O_{a,b}(U^{-5/8})$. For each fixed $0<\delta<1/8$, the relative error is $O_{a,b}(U^{-\delta})$ whenever $m^2/(4U)\le(1/8-\delta)\log U$.

## Joint prime-factor counts with a moving shift

Assume the four inputs above. Write $\omega(n)$ and $\Omega(n)$ for the prime-factor counts without and with multiplicity, respectively. There is an absolute $c>0$ such that for each fixed integer $\ell\ge1$ there are constants $X_0(\ell)$ and $C_\ell>0$ with the following property. For every real $X\ge X_0(\ell)$, put $U=\log\log X$. Uniformly for integers $1\le h\le e^{c\sqrt U}$, all residues $b\bmod\ell$, all $(F_1,F_2)\in\{\omega,\Omega\}^2$ and all $(k_1,k_2)\in\mathbb Z^2$, the count $\ell X^{-1}\#\{1\le n\le X:n\equiv b\pmod\ell,\ F_1(n)=k_1,\ F_2(n+h)=k_2\}$ differs from $(2\pi U)^{-1}\exp(-((k_1-U)^2+(k_2-U)^2)/(2U))$ by at most $C_\ell U^{-9/8}$. For each fixed $0<\delta<1/8$, the relative error is $O_\ell(U^{-\delta})$ when $((k_1-U)^2+(k_2-U)^2)/(2U)\le(1/8-\delta)\log U$.

## Files and SHA-256

| Public manuscript | SHA-256 of public file | SHA-256 of corresponding reviewed Chinese manuscript |
| --- | --- | --- |
| [Adjacent divisor ratios](adjacent-divisor-ratio.zh.md) | 5CA814182BB38811880AE56A6A9527844736D7E1DFAA1D88FC81927DCF221025 | BBBC6CDA00A3BF2C4EB9E00BEB14C77AE921D24415FEA5F48B0052B4524BB73A |
| [Joint prime-factor counts with a moving shift](moving-shift-joint-erdos-kac.zh.md) | 2A1A8D59643B5D7FA2301361574F993E2517DA6BBD0DEB064ACB75BA98B4F9F1 | F0AED898C71F06D94D113233F774DAEDEB424679B3A1BC4C5A58F9D404EF3E9A |

This README contains the English theorem statements and file digests. The two proof files are in Chinese. Source links and Markdown math delimiters were adapted for GitHub. The original statements, lemmas and proof text were preserved. After the review, two non-mathematical edits were made to the status notes of both public files (a book citation now points to the publisher DOI, and the wording about an imported theorem was made neutral); the digests above are those of the files in this repository.

## Adjacent smooth integers (package added later on 11 December 2026)

A third result is in [adjacent-smooth/](adjacent-smooth/README.md). It does not use the four inputs above. Its inputs are the pinned OpenAI preprint on the joint Dickman law for consecutive integers, Matomäki–Radziwiłł's short-interval theorems for multiplicative functions, and the one-variable estimates of Hildebrand–Tenenbaum. Like the two proofs above, it was written by AI and independently reviewed by another AI, has received no human peer review and has no Lean formalization.

Put $U=\log\log X$, let $P^+(n)$ be the largest prime factor of $n$ with $P^+(1)=1$, and let $\rho$ be the Dickman–de Bruijn function. Using the cited inputs, for every sufficiently large real $X$ and uniformly for all real $u,v\ge1$, the ordinary normalized count $X^{-1}\#\{1\le n\le X:P^+(n)\le X^{1/u},\ P^+(n+1)\le X^{1/v}\}$ equals $\rho(u)\rho(v)+O(U^{-1/100})$ with an absolute implied constant. The same estimate holds for the thresholds $n^{1/u},(n+1)^{1/v}$ and for $n^{1/u},n^{1/v}$. If $1\le u,v\le\log U/(500\log\log U)$, each of the three normalized counts equals $\rho(u)\rho(v)(1+O(U^{-1/200}))$ uniformly. An all-cutoff error $O((\log X)^{-c})$ with fixed $c>0$ remains open in this work.

The package README lists its files and SHA-256 digests; the all-parameter manuscript cites the fixed square-root case and seven appendices as lemmas.

## Adjacent smooth integers with a log-power error (package added later on 11 December 2026)

A further package is in [adjacent-smooth/log-power/](adjacent-smooth/log-power/README.md). The package above records that an all-cutoff error of size a negative power of log X was open when it was written; this later package contains a paper proof of that bound, and a corollary on the ordering of largest prime factors. Its inputs are the pinned OpenAI preprint on ordinary two-point correlations, a Tao–Teräväinen preprint, and published theorems of Matomäki–Radziwiłł, Matomäki–Radziwiłł–Tao, Ford and Hildebrand–Tenenbaum; the package README lists them with versions. The proofs were written by AI, independently reviewed by a second AI and given a targeted AI check; they have received no human peer review and are not formalized.

**Joint theorem.** Let $P^+(n)$ be the largest prime factor of $n$, with $P^+(1)=1$, and let $
ho$ be the Dickman–de Bruijn function. There are absolute constants $c,C>0$ and $X_0$ such that for every real $X\ge X_0$ and all real $u,v\ge1$,
$$
 \left|\frac1X\sum_{1\le n\le X}\mathbf 1_{P^+(n)\le X^{1/u}}
   \mathbf 1_{P^+(n+1)\le X^{1/v}}-\rho(u)\rho(v)\right|
 \le C(\log X)^{-c}.
$$
The error is absolute and uniform in $u,v$. The same conclusion holds with moving thresholds $n^{1/u},(n+1)^{1/v}$, and with $n^{1/u},n^{1/v}$. For $u=v=2$, the main term is $(1-\log 2)^2$.

**Strict ordering corollary.** For every sufficiently large real $X$, with $U=\log\log X$, and for either relation $\triangleleft\in\{<,>\}$, one has
$$
 \frac1X\#\{1\le n\le X:P^+(n)\triangleleft P^+(n+1)\}
   =\frac12+O(U^{-1/200}),
$$
with an absolute implied constant. The proof uses the earlier public all-parameter joint estimate, equation (1).

## Lean formalization of the first two theorems (added later on 11 December 2026)

The folder [lean/](lean/README.md) contains Lean 4 sources for the adjacent-divisor-ratio theorem and the moving-shift joint theorem. Both formal theorems keep the four analytic inputs as explicit hypotheses, compile at trust level 0 against pinned dependencies, and depend only on the three standard axioms. They use four community proofs accepted on the Goldbach platform, referenced by revision. The sources were produced and checked by AI systems and have not been reviewed by a human.

## Three consecutive square-root-smooth integers: positive lower density (added later on 11 December 2026)

The folder [three-consecutive-smooth/](three-consecutive-smooth/README.md) contains a paper proof that, for every sufficiently large real $X$, at least $c_0X$ integers $m\le X$ have $m-1$, $m$, $m+1$ all free of prime factors above $\sqrt X$, for some $c_0>0$ that the proof does not compute. The exact proportion remains open. The proof was written by an AI system, reviewed once by an independent AI reviewer and challenged once more by another AI reviewer. It has had no human review and has no formalization. No novelty or priority is claimed.

## Exact density of three consecutive square-root-smooth integers: a reduction (added later on 11 December 2026)

The folder [three-consecutive-smooth/exact-density/](three-consecutive-smooth/exact-density/README.md) contains a paper reduction of the open problem whether the proportion of three consecutive integers free of prime factors above $\sqrt X$ tends to $(1-\log 2)^3$. Given the one-point and two-point inputs, the problem is equivalent to the vanishing of one signed discrepancy over the large prime factor of the middle integer. That discrepancy estimate is not proved here; the problem remains open. The note was written by an AI system and reviewed by an independent AI reviewer. It has had no human review and has no formalization. No novelty or priority is claimed.
