# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kotesovec’s summatory conjecture for the diamond theta series (OEIS A005926)

## Original statement

    Let $T_j=j(j+1)/2$ and let $\psi(X)=\sum_{j\ge 0}X^{T_j}$ in the ring $\mathbb{Z}[[X]]$ of formal power series. For each $k\ge 0$, let $a(k)$ be the coefficient of $X^k$ in
    $$X^3\bigl(\psi(X^8)^3+\psi(-X^8)^3\bigr).$$
    These are the coefficients of the diamond theta series about the midpoint of an edge, indexed as in OEIS A005926. Prove Kotesovec's asymptotic
    $$\sum_{k=1}^{N} a(k) \sim \frac{\pi}{48}N^{3/2}\qquad (N\to\infty).$$
    Equivalently, the sum divided by $N^{3/2}$ converges to $\pi/48$ as $N$ tends to infinity through the natural numbers.

## Source or original work

    Vaclav Kotesovec, summatory conjecture in The On-Line Encyclopedia of Integer Sequences, A005926, revision 49, FORMULA (%F), 26 November 2026 (bibkey kotesovec2026a005926). Andrew J. Morris supplied the generating function in the same field on 22 November 2026.

## Definitions and assumptions

    The indices $j,k,N$ are natural numbers. The sum includes both endpoints $1$ and $N$ and is empty at $N=0$. The normalized limit is taken in $\mathbb{R}$.
