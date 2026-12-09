# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strong stochastic dominance conjecture for unequal-probability coupon collection

## Original statement

    For every pair of positive integers $N,n$, take two probability vectors $p,q$ on the same $N$ labels. Write $Y_n$ for the number of distinct labels observed in $n$ independent draws with replacement. The conjecture asserts that if $p\prec q$, then $Y_n$ under $p$ strongly stochastically dominates $Y_n$ under $q$.
    
    Explicitly, there must be a real number $c$ such that for every $k\in\mathbb{N}$,
    $$
    \begin{aligned}
     k\le c &\implies \Pr_p(Y_n=k)\le \Pr_q(Y_n=k),\\
     k>c &\implies \Pr_p(Y_n=k)\ge \Pr_q(Y_n=k).
    \end{aligned}
    $$

## Source or original work

    N. Zoroa, E. Lesigne, M. J. Fernández-Sáez, P. Zoroa and J. Casas, The coupon collector urn model with unequal probabilities in ecology and evolution, arXiv:1608.00155v1 (2016). §8, unnumbered conjecture on p. 30 following Definition 8.2, which starts on p. 28.

## Definitions and assumptions

    Each probability vector $r\in\{p,q\}$ has nonnegative entries summing to one, and the same vector is used at each draw. If $r^\downarrow$ denotes the coordinates of $r$ in nonincreasing order, then $p\prec q$ means $\sum_{i=1}^{j}p_i^\downarrow\le\sum_{i=1}^{j}q_i^\downarrow$ for every $1\le j<N$, with equal full sums. A sequence of labels $(i_1,\ldots,i_n)$ has probability $\prod_{t=1}^{n}r_{i_t}$ under $r$. Thus $\Pr_r(Y_n=k)$ is the sum of these products over the sequences with exactly $k$ distinct labels.
