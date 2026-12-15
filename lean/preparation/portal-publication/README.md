# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Telveenus’s cubic permutation and complete permutation polynomial counts

## Original statement

    For every modulus in the stated range, prove the two total count formulas.
    
    $$
    \begin{aligned}
    N_{\mathrm{perm}}(n) &= K^3(\eta K-1)\prod_i q_i(q_i-1),\\
    N_{\mathrm{complete}}(n) &= K^3(K-1)\prod_i q_i(q_i-2).
    \end{aligned}
    $$

## Source or original work

    A. Telveenus, arXiv:2608.09136v2, 11 August 2026, Section 4, printed page 8, Open Question.

## Definitions and assumptions

    Let $n$ be any integer with $n>2$. The T-quaternion ring is $R_n=(\mathbb Z/n\mathbb Z)[t]/(t^2+3)$, where $t$ represents $i+j+k$. Count formal polynomials $f=AX^3+BX^2+CX+D$ over $R_n$ with $A\ne0$. Each admissible choice of the four coefficients contributes once, with all choices of $D$ included. Write $N_{\mathrm{perm}}(n)$ for the count for which $f$ induces a bijection of $R_n$, and $N_{\mathrm{complete}}(n)$ for the count for which both $f$ and $f+X$ induce bijections.
    
    Define the multiset $(q_i)_i$ of residue field sizes using the distinct primes $p\mid n$. For $p=2$ or $p=3$ include one copy of $p$. For any other $p$, include two copies of $p$ if $-3$ is a square in $\mathbb F_p$, and one copy of $p^2$ otherwise. Set $K=n^2/\prod_i q_i$, and set $\eta=2$ if $3\mid n$ and $\eta=1$ otherwise.
