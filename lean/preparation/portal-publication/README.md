# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can dimension-preserving fuzzifying operations increase spectral-distance maximal coherence?

## Original statement

    Do there exist a finite dimension $d\ge 1$, an outcome count $n>2$, an $n$-outcome positive operator-valued measure (POVM) $A$ on $\mathbb C^d$, and a dimension-preserving fuzzifying operation $F$ as defined below such that
    $$
    C_{D_\infty}^{\max}(F(A))>C_{D_\infty}^{\max}(A)?
    $$

## Source or original work

    Kyunghyun Baek, Yonggi Jo, and Hyunchul Nha pose the general monotonicity question in Section III.C. Equation 12 defines the dimension-preserving class, and Equation 32 supplies the spectral distance used in Section IV.A. The Trureturing dossier poses the dimension-preserving follow-up in its Triage table.

## Definitions and assumptions

    A POVM $A=(A_x)_{x=1}^n$ consists of positive semidefinite matrices with $\sum_{x=1}^n A_x=I_d$. Fix an orthonormal reference basis, and let $\mathcal I(d,n)$ be the set of $n$-outcome POVMs on $\mathbb C^d$ whose effects are all diagonal in that basis.
    
    For two POVMs on this space with the same outcome labels, use the spectral distance
    $$
    D_\infty(A,B)=\tfrac12\sum_{x=1}^n \lVert A_x-B_x\rVert_{\mathrm{op}},
    $$
    where the norm is the operator norm induced by the Euclidean norm. The maximal coherence is
    $$
    C_{D_\infty}^{\max}(A)
    =\max_{U\in\mathrm U(d)}\ \min_{B\in\mathcal I(d,n)}
    D_\infty\bigl((U^\dagger A_xU)_{x=1}^n,B\bigr).
    $$
    The same unitary acts on every effect.
    
    A dimension-preserving fuzzifying operation acts by
    $$
    F(A)_x=\alpha\,\Phi(A_x)+(1-\alpha)q_x I_d,
    $$
    where $\alpha\in[0,1]$, $q=(q_x)_{x=1}^n$ has $q_x\ge 0$ and $\sum_xq_x=1$, and $\Phi:M_d(\mathbb C)\to M_d(\mathbb C)$ is a completely positive unital map in the Heisenberg picture. Equivalently, for some finite family of $d$-by-$d$ complex matrices $K_j$,
    $$
    \Phi(X)=\sum_j K_j^\dagger X K_j\quad\text{for all }X\in M_d(\mathbb C),
    \qquad \sum_j K_j^\dagger K_j=I_d.
    $$
    The operation preserves the outcome labels.
