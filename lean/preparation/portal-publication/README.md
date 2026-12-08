# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani conjecture at (5,4) in all finite dimensions

## Original statement

    Let $d$ be any positive integer and let $H,K\in M_d(\mathbb C)$ be Hermitian. Let $\mathcal W_{5,4}$ be the set of all $\binom94=126$ ordered words of length nine with five copies of the first letter and four copies of the second. For each word $w$, write $w(\exp H,\exp K)$ for the matrix product in the given order. Prove
    
    $$
    \operatorname{Tr}\exp(5H+4K)
    \le \frac1{126}\sum_{w\in\mathcal W_{5,4}} \operatorname{Tr} w(\exp H,\exp K).
    $$
    
    Here $\operatorname{Tr}$ is the ordinary, unnormalized trace. Reversing a word conjugates its trace, so the sum of traces is real. The trace on the left is real because $\exp(5H+4K)$ is Hermitian. The zero-dimensional extension has both traces equal to zero.

## Source or original work

    Daniel Hägele, arXiv:2611.00129v1, §1, p. 2, equation (1), lower inequality (L₅,₄), and Theorem 1. The introduction identifies the lower bound as open in general. At (5,4), Theorem 1 covers dimensions at most two. Section 7 discusses the earliest outstanding bidegrees. Open Quantum Problems, Problem 40, attributes the refinement to Hägele.

## Definitions and assumptions

    Two arbitrary Hermitian complex matrices of the same finite size. Both factors are ordinary matrix exponentials. Count each ordered word once. Lean uses Fin d for the matrix indices, including d=0, and states the comparison in ℝ using the real parts of the traces.
