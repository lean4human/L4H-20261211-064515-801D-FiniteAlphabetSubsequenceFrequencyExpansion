# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bruda's finite alphabet subsequence frequency conjecture

## Original statement

    For every such $m,p,k$, there exist real polynomials $q_1,\ldots,q_{m-1}$ and a nonnegative integer $N$ such that for every integer $n\ge N$,
    $$
    B_p^{(m)}(n,k)=\sum_{i=1}^{m-1}q_i(n)(m-i)^n.
    $$
    The first polynomial satisfies $\deg q_1\le \ell-r+1$, with the zero polynomial assigned degree $-\infty$. Moreover, $\deg q_1=\ell-r+1$ whenever either of the following holds.
    
    1. Some run of $p$ has length one.
    2. The first or last run of $p$ has length $b\ge 2$ and $k=\binom{b+s}{b}$ for some integer $s\ge 0$.

## Source or original work

    Glenn Bruda, Enumerating binary words restricted by subsequence frequency, 2026, first arXiv version, page eighteen, section four, first subsection, conjecture one. Bruda reports immediately after the conjecture that Valentino Vito gave an affirmative resolution, with a paper then in preparation.

## Definitions and assumptions

    Let $m\ge 2$ be an integer and let $A_m=\{0,1,\ldots,m-1\}$. Fix an arbitrary word $p\in A_m^\ell$ with $r\ge 2$ runs and an arbitrary integer $k\ge 1$. A run is a maximal consecutive block of equal letters. For a word $w\in A_m^n$, an occurrence of $p$ is a choice of positions $1\le i_1<\cdots<i_\ell\le n$ with $w_{i_j}=p_j$ for each $j$. Distinct choices of positions count separately. Write $c_p(w)$ for the number of these choices and put
    $$
    B_p^{(m)}(n,k)=\bigl|\{w\in A_m^n:c_p(w)=k\}\bigr|.
    $$
