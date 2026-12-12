# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equality of irrationality and Diophantine exponents for regular episturmian words

## Original statement

    For an integer base $b\ge 2$ and a right-infinite digit word $t=t_1t_2\cdots$ with $t_n\in\{0,\ldots,b-1\}$, put $\xi_{t,b}=\sum_{n\ge 1} t_n/b^n$. Peltomäki asks whether
    $$\mu(\xi_{t,b})=\operatorname{dio}(t)$$
    for every such base and every regular episturmian digit word $t$ of period $d$ with partial quotients $(a_k)_{k\ge 1}$ satisfying $d=2$ or $\limsup_{k\to\infty} a_k\ge 3$.
    
    The irrationality exponent $\mu(\xi)$ is the supremum of the real $\rho$ for which $|\xi-p/q|<q^{-\rho}$ holds for infinitely many distinct rationals $p/q$, written in lowest terms with $q\ge 1$. The Diophantine exponent $\operatorname{dio}(t)$ is the supremum of the real $\rho$ for which $t$ has arbitrarily long prefixes $UV^e$ with $|UV^e|/|UV|\ge\rho$. Here $U$ and $V$ are finite words, $V$ is nonempty and $V^e$ is a fractional power with $e\ge 1$, consisting of complete copies of $V$ followed by a possibly empty proper prefix of $V$. Both suprema may be infinite.

## Source or original work

    Jarkko Peltomäki, Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents. European Journal of Combinatorics, volume 118, article 103942, 2024. Section Seven, page forty-five of the third arXiv version, the paragraph immediately after the proof of Proposition Seven dot Seven.

## Definitions and assumptions

    Take integers $2\le d\le b$. A regular directive word of period $d$ is a concatenation $\Delta=x_1^{a_1}x_2^{a_2}\cdots$ of constant runs with positive integer lengths $a_k$, where $x_1,\ldots,x_d$ are pairwise distinct digits and $x_{k+d}=x_k$ for every $k\ge 1$. The run lengths $a_k$ are the partial quotients. Write $\Delta=y_1y_2\cdots$ and form $u_1=\varepsilon$ and $u_{k+1}=(u_k y_k)^{(+)}$, where $w^{(+)}$ is the shortest palindrome with prefix $w$. The standard word with directive $\Delta$ is the limit of the $u_k$. A word $t$ is episturmian with directive $\Delta$ if it has exactly the same finite contiguous factors as that standard word. The condition $\limsup_{k\to\infty}a_k\ge 3$ means that $a_k\ge 3$ for infinitely many $k$.
