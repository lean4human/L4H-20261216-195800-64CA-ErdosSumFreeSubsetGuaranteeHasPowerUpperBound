# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 790 on a power below one bounding the sum-free subset guarantee

## Original statement

    Call a finite set $B$ sum-free if no $b\in B$ is a sum of two or more distinct elements of $B\setminus\{b\}$. For each $n\in\mathbb{N}$, let $l(n)$ be the largest integer $k$ such that every $n$-element set of real numbers contains a sum-free subset of size at least $k$.
    
    Erdős conjectured that there is a real constant $c>0$ such that $l(n)<n^{1-c}$ for every sufficiently large integer $n$.
    
    The 1975 theorem of Choi, Komlós and Szemerédi gives $l(n)\ll n/\log n$. For each fixed $c>0$, the ratio of $n/\log n$ to $n^{1-c}$ tends to infinity. A 2026 manuscript by Samuel Korsky claims $l(n)\gg n/(\log n)^2$, which would refute this conjecture if verified.

## Source or original work

    Paul Erdős, Problems and results on combinatorial number theory (1973), Section 9, printed page 130, PDF page 14.

## Definitions and assumptions

    The summands are distinct, their number may be any integer at least two, and the element on the other side is excluded from the summands. The Lean target uses finite sets of integers, with zero and negative values allowed. This gives the same $l(n)$ as for real sets. For a fixed real configuration $a_1,\ldots,a_n$, consider the differences $a_i-a_j$ for $i\ne j$ and the forms $a_i-\sum_{j\in I}a_j$ with $i\notin I$ and $|I|\ge 2$. A rational linear functional on the rational span of the configuration can avoid the finitely many hyperplanes on which a nonzero such form vanishes. It also preserves the zero forms by linearity. Clear denominators with a common positive integer multiplier to obtain distinct integers with exactly the same forbidden relations in every subset. The reverse comparison uses the inclusion of the integers in the reals.
