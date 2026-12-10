# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A396805

## Original statement

    For every natural number $n\ge 1$, prove that the exponential generating function coefficient $a(n)$ of OEIS A396805 is odd if and only if $n$ is odd.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396805 (2026), first conjecture in COMMENTS and defining equation in FORMULA (1.b).

## Definitions and assumptions

    The sequence starts at $n=1$ and has nonnegative integer coefficients. Its exponential generating function is the formal power series
    $$
    A(x)=\sum_{n\ge 1}a(n)\frac{x^n}{n!}\in\mathbb{Q}[[x]],
    \qquad
    A(x)=x\exp\!\bigl(A^{\circ 5}(x)\bigr).
    $$
    Here $A(0)=0$ and $A^{\circ 5}$ is the fivefold composition of $A$ with itself. Equivalently, $a(n)=n![x^n]A(x)$. The coefficient sequence is extended by $a(0)=0$ in Lean.
