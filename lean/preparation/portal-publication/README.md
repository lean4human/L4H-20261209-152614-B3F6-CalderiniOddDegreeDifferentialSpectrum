# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Calderini’s conjecture on the differential spectrum of inverse plus fifth power in odd degree

## Original statement

    Prove that for every such $m$ and $F$ the differential spectrum satisfies
    
    $$
    \omega_2=2^{2m-2},\qquad
    \omega_4=2^{m-2}(2^{m-1}-1),\qquad
    \omega_0=(q-1)q-\omega_2-\omega_4.
    $$
    
    For every nonnegative integer $k\notin\{0,2,4\}$, prove that $\omega_k=0$.

## Source or original work

    Marco Calderini, On the Differential 4-Uniformity of Polynomial Perturbations of the Inverse Function, arXiv:2612.04615v1 (2 December 2026). Remark 8.10 and the differential-spectrum clause of §10.1, Question (5).

## Definitions and assumptions

    Let $m\ge 3$ be odd, let $q=2^m$, and let $F$ be any field of order $q$. Write $F^\times=F\setminus\{0\}$ and set $f(x)=x^{-1}+x^5$ with $0^{-1}=0$. For each integer $k\ge 0$, let $\omega_k$ count the ordered pairs $(\alpha,\beta)\in F^\times\times F$ for which exactly $k$ elements $x\in F$ satisfy $f(x+\alpha)+f(x)=\beta$.
