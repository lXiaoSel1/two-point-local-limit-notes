# Quantitative laws for adjacent smooth integers

Dated 11 December 2026 (UTC). The Chinese manuscripts are paper proofs written by AI and independently reviewed by another AI. They have received no human peer review and have no accompanying Lean formalization. The main manuscript uses the pinned OpenAI 012 preprint, Matomäki–Radziwiłł's *Multiplicative functions in short intervals II*, and the published one-variable estimates of Hildebrand–Tenenbaum. MR II Theorem 1.7 and Corollary 1.10(ii) are cited at arXiv:2007.04290v1, listed as a preprint in Matomäki's bibliography. Hildebrand–Tenenbaum's *Integers without large prime factors* was published in *Journal de Théorie des Nombres de Bordeaux* **5** (1993). Its equations (1.7)–(1.10) specify the Dickman asymptotic, the single-variable bound and its range. The scalar appendix additionally cites the published 2016 MR and the corrected 2015 MRT estimates. The four Elliott repository inputs are unused. [Main manuscript](adjacent-smooth-all-parameters.zh.md) · [MR II](https://arxiv.org/abs/2007.04290v1) · [Hildebrand–Tenenbaum](https://doi.org/10.5802/jtnb.101)

## Theorem for all parameters

Put $U=\log\log X$, let $P^+(n)$ be the largest prime factor of $n$ with $P^+(1)=1$, and let $\rho$ be the Dickman–de Bruijn function. Using the cited inputs, for every sufficiently large real $X$ and uniformly for all real $u,v\ge1$, the ordinary normalized count $X^{-1}\#\{1\le n\le X:P^+(n)\le X^{1/u},\ P^+(n+1)\le X^{1/v}\}$ equals $\rho(u)\rho(v)+O(U^{-1/100})$ with an absolute implied constant. The same estimate holds for the thresholds $n^{1/u},(n+1)^{1/v}$ and for $n^{1/u},n^{1/v}$. If $1\le u,v\le\log U/(500\log\log U)$, each of the three normalized counts equals $\rho(u)\rho(v)(1+O(U^{-1/200}))$ uniformly. An all-cutoff error $O((\log X)^{-c})$ with fixed $c>0$ remains open in this work.

## Theorem at fixed square-root thresholds

Let $P^+(n)$ denote the largest prime factor of $n$ for $n\ge2$, with $P^+(1)=1$. Using the cited inputs, for every sufficiently large real $X$ we have $X^{-1}\#\{1\le n\le X:P^+(n)\le\sqrt X,\ P^+(n+1)\le\sqrt X\}=(1-\log 2)^2+O((\log\log X)^{-1/100})$. The same estimate holds if the two thresholds are replaced by $\sqrt n$ and $\sqrt{n+1}$, respectively. The count is unweighted and the error in the normalized count is absolute. This proves the quantitative assertion at the fixed pair $u=v=2$.

## Files and SHA-256

The main manuscript, the supporting square-root proof, and the seven proof appendices are in Chinese. Links to those files are relative within this package. Each public digest binds the indicated file, and each source digest binds the whole corresponding reviewed Chinese document. Public editing updates source links and formatting and omits internal draft-status notes. The mathematical statements and derivations are preserved.

| File | Public SHA-256 | Corresponding frozen source SHA-256 |
| --- | --- | --- |
| [All-parameter main manuscript](adjacent-smooth-all-parameters.zh.md) | 0CDCC6F82D9E7E306D2DC9DED466B4E2915F15DFFC75BF9A4FE570F11E1A88AA | DE1E04C95BACB68E60BC41BA991A3482E8A79D2E489A11FDE9B102FE21C5DF84 |
| [adjacent-square-root-smooth.zh](adjacent-square-root-smooth.zh.md) | 92E04E1DC08E87423515D0AF35890597C73DED4BA7B4A10DBA5228ABDE807F31 | 6881DB89BAFAE0A1C00E7F5DFB8F4EA011619CC7935B80E4593D0702A2E4A6AF |
| [a-scalar-and-short-averages.zh](appendices/a-scalar-and-short-averages.zh.md) | 8EEB61A9F410EEE4E97EC9BF4F536FC34244692F556413C8DA7CA79DC005913F | 7A4EB4B9FEADD9B727E89CD77C62E7B8D5FC2A34FC5914BB427C3998A4F40F7B |
| [b-separated-amplification.zh](appendices/b-separated-amplification.zh.md) | 7C9C7E09C0717601C6D85C7EB8912564EB3EDF95692D0CBAB823F9C01E37846A | A5860C99E90B9D3CB110FADEA9A60C2EC2BE8FF83743CACA5454D65CCF104E47 |
| [c-finite-prime-product-law.zh](appendices/c-finite-prime-product-law.zh.md) | D9C8A0E3474331EC26C7E7085143FA4D51E82749AABDB7994BAF55061EE5BF7D | 5D47CD5AAC6BEC60059404BABE8E5B53543F82CDA8888EDF49A8433C09919C1E |
| [d-offdiagonal-and-crt.zh](appendices/d-offdiagonal-and-crt.zh.md) | CC96BBE83CB3B0604C3680221EC2B1302B52F285AE7F68EFB4DA9C8BD81B9420 | 4243A9A8DFF4A2AFB1B51665EAD6D7D60DAA249DD37D5C021ECA79BFBCE2BAB2 |
| [e-integrated-kernel.zh](appendices/e-integrated-kernel.zh.md) | 2B45E8A7CB34B2A088443B6FE84D3E9B316E20F593383FAADD118B1CA5326FA1 | 3D7034B21388D2BFC887B7728C442BAD62D7E3AC1D5E0B25BA1C8E33DDB2CC57 |
| [f-finite-sampling.zh](appendices/f-finite-sampling.zh.md) | C35F3E883D7E096DB878B563589CF569ABCC587B92B435FC6018D38B6DE9C823 | 265A49387F1493CE94F26698117601E9B1A1174A0D7F5B3A0A10ACC8DE064F1C |
| [g-fourier-main-kernel.zh](appendices/g-fourier-main-kernel.zh.md) | E6141E77BEA81942FC46D40A0DAFEF609AA59FD2B93EC1E47019E147D879DF9C | E94C76CB33ECF2DA40E9A238873074C5489178B82DD8AE1A3ED554624EC1FB0B |
