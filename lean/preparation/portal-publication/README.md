# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang–Yīng–Schmid Conjecture 1 on finite preparation certification of nonclassical measurements

## Original statement

    Prove that for every POVM $M$ satisfying the assumptions below, there exist finitely many density matrices $\rho_1,\dots,\rho_n$ on $\mathbb{C}^d$, real coefficients $w_{ab}$, and a real bound $c$ such that every generalized-noncontextual table $p$ for these preparations and $M$ satisfies
    $$\sum_{a=1}^{n}\sum_{b=1}^{m} w_{ab}p_{ab}\le c,$$
    and the Born table strictly violates the bound according to
    $$c<\sum_{a=1}^{n}\sum_{b=1}^{m} w_{ab}\operatorname{Re}\operatorname{Tr}(\rho_a M_b).$$

## Source or original work

    Yujie Zhang, Yìlè Yı̄ng and David Schmid, Quantifiers and witnesses for the nonclassicality of measurements and of states, arXiv:2504.02944v3 (23 July 2026). Quantum, DOI 10.22331/q-2026-07-30-2180. §4.3, Conjecture 1, printed and PDF p. 10, following Example 4.

## Definitions and assumptions

    Let $d,m\ge 1$ be arbitrary integers and let $M=(M_b)_{b=1}^{m}$ be a positive operator-valued measure (POVM) on $\mathbb{C}^d$. Each $M_b$ is positive semidefinite and $\sum_b M_b=I_d$. A density matrix is positive semidefinite with trace one.
    
    For a family $(\rho_a)_{a\in A}$ of density matrices, a generalized-noncontextual table $p=(p_{ab})$ admits a single discrete ontological model with an arbitrary set $\Lambda$ of ontic states. The model has nonnegative preparation weights $\mu_a(\lambda)$ with $\sum_{\lambda\in\Lambda}\mu_a(\lambda)=1$, and nonnegative responses $\xi_\lambda(b)$ with $\sum_b\xi_\lambda(b)=1$. It reproduces each entry by the convergent sum $p_{ab}=\sum_{\lambda\in\Lambda}\xi_\lambda(b)\mu_a(\lambda)$. For each $\lambda$, the assignments respect every real effect identity and every finitely supported real preparation identity, as expressed in the two implications
    $$
    \sum_b\beta_bM_b=0\ \Longrightarrow\ \sum_b\beta_b\xi_\lambda(b)=0.
    $$
    $$
    \sum_{a\in A}\alpha_a\rho_a=0\ \Longrightarrow\ \sum_{a\in A}\alpha_a\mu_a(\lambda)=0.
    $$
    
    Assume $M$ is nonclassical. This means that, when $A$ indexes all density matrices on $\mathbb{C}^d$, the full Born table $(\operatorname{Re}\operatorname{Tr}(\rho_aM_b))_{a,b}$ admits no such common model.
