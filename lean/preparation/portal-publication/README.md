# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bae, Bera, Chruściński, Hiesmayr and McNulty’s Conjecture 1 on the minimum number of mutually unbiased bases for bound entanglement detection

## Original statement

    Fix an integer $r\ge 2$ and set $d=2^r$. Say a positive integer $m$ is a detecting size if there exist a family $\mathcal M_m$ of $m$ pairwise mutually unbiased orthonormal bases of $\mathbb C^d$ with the computational basis first, a shift $s\in\mathbb Z/d\mathbb Z$, and a density matrix $\rho$ on $\mathbb C^d\otimes\mathbb C^d$ such that
    $$
    \rho^\Gamma\succeq 0,\qquad
    \operatorname{Re}\operatorname{Tr}\bigl(W^\Gamma(\mathcal M_m,s)\rho\bigr)<0.
    $$
    Here $W^\Gamma$ is the paper’s shifted witness given below. Is it true that for every such $r$ the least detecting size is $d/2+1=2^{r-1}+1$? This asserts detection at that size and excludes detection with every smaller positive size.

## Source or original work

    Bae, Bera, Chruściński, Hiesmayr and McNulty, Section VIII, Conjecture 1, p. 8 of arXiv:2108.01109v2. The witness and separable-state bound are in §II, Eqs. (3)–(4), p. 3.

## Definitions and assumptions

    Write $u_{\alpha i}$ for vector $i$ in basis $\alpha$, with $u_{0i}=e_i$. Mutual unbiasedness means $|\langle u_{\alpha i},u_{\beta j}\rangle|^2=1/d$ for all $\alpha\ne\beta$ and $i,j$. Let $P_{\alpha i}=u_{\alpha i}u_{\alpha i}^*$ and $E_{\ell\ell}=e_\ell e_\ell^*$. A bar denotes entrywise conjugation and indices $\ell+s$ are taken modulo $d$. The witness is the partial transpose of Eq. (4).
    
    $$
    W^\Gamma(\mathcal M_m,s)=\frac{d+m-1}{d} I_{d^2}
    -\sum_{\ell=0}^{d-1} E_{\ell\ell}\otimes E_{\ell+s,\ell+s}
    -\sum_{\alpha=1}^{m-1}\sum_{i=0}^{d-1} P_{\alpha i}\otimes \overline{P_{\alpha i}}.
    $$
    A density matrix satisfies $\rho\succeq 0$ and $\operatorname{Tr}(\rho)=1$. The partial transpose $\Gamma$ acts on the second subsystem, so $(\rho^\Gamma)_{(x,y),(x',y')}=\rho_{(x,y'),(x',y)}$. The separable-state bound in Eq. (3) ensures that a strictly negative expectation certifies entanglement.
