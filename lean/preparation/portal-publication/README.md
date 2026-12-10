# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cui–Sun Conjecture 2.1 on integral telescopers for odd-power weighted Legendre sums

## Original statement

    Let $P_n(x)\in\mathbb{Q}[x]$ be the Legendre polynomials defined by
    $$
    P_0(x)=1,\qquad P_1(x)=x,\qquad
    (n+1)P_{n+1}(x)=(2n+1)xP_n(x)-nP_{n-1}(x)\quad(n\ge 1).
    $$
    
    For each positive integer $m$, do there exist polynomials $f_i(s)\in\mathbb{Z}[s]$ of exact degree $i$ for $0\le i<m$ with the following property? For $q\in\mathbb{Z}$, define
    $$
    L_m(q,t)=(2q+1)^{2m}t^m+\sum_{i=0}^{m-1}f_i\bigl((2q+1)^2\bigr)t^i.
    $$
    The same family $(f_i)_{0\le i<m}$ must give the following identity in $\mathbb{Q}[x]$ for every positive integer $p$.
    $$
    (1-x)^{m+1}\sum_{n=0}^{p-1}(2n+1)^{2m+1}P_n(x)
    =pL_m(p,1-x)P_{p-1}(x)-pL_m(-p,1-x)P_p(x).
    $$

## Source or original work

    Li-Li Cui and Zhi-Hong Sun, Curious identities involving Legendre polynomials and Apéry-like numbers, arXiv:2607.12330v1 (2026), §2, Conjecture 2.1, p. 10. DOI 10.48550/arXiv.2607.12330.

## Definitions and assumptions

    For fixed $m$, the coefficient family is independent of $p$. Exact degree zero requires $f_0$ to be a nonzero integer constant polynomial. The identity includes $x=1$.
