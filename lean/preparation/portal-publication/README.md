# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can a Talagrand compactum have the two-disjoint-copies property?

## Original statement

    Does there exist a realisation of Talagrand’s construction scheme, as specified below, whose final compact space $T$ has the two-disjoint-copies property? This means that there is a sequence $(C_n)_{n\in\mathbb N}$ of nonempty compact subsets of $T$ such that for every $n\in\mathbb N$ there are disjoint subsets $A_n,B_n\subseteq C_n$ and homeomorphisms from $C_{n+1}$ onto $A_n$ and onto $B_n$. All subsets have their inherited topologies.

## Source or original work

    Tomasz Kania and Jerzy Kąkol, Talagrand compacta, 2DCP, and pointwise quotients, second arXiv version. Section Eight, Problem Eight dot One, PDF page nineteen.

## Definitions and assumptions

    Put $\Omega=\omega_1$ and give $2=\{0,1\}$ the discrete topology. A realisation uses nonempty closed subspaces $K_\alpha\subseteq 2^\alpha$ for $\omega\le\alpha\le\Omega$, with the product topology on each cube and with surjective coordinate restrictions $\pi_{\beta,\alpha}\colon K_\alpha\to K_\beta$ for $\omega\le\beta\le\alpha\le\Omega$. Start with $K_\omega=2^\omega$. At every successor let $K_{\alpha+1}=(Y_\alpha\times\{0\})\cup(Z_\alpha\times\{1\})$, where $Y_\alpha,Z_\alpha$ are closed in $K_\alpha$ and cover $K_\alpha$. At each limit $\rho>\omega$, require $K_\rho$ to consist of exactly the threads whose earlier coordinate restrictions lie in the corresponding $K_\alpha$. The final space is $T=K_\Omega$.
    
    For each proper stage $\beta$, enumerate all sequences of pairwise disjoint nonempty clopen subsets of $K_\beta$ as $(U_n(\beta,\gamma))_{n\in\mathbb N}$ for $\gamma<\Omega$. Use one scheduling map $\eta$ on the proper stages, with values in $[\omega,\Omega)\times\Omega$. If $\eta(\theta)=(\beta,\gamma)$, then $\beta,\gamma\le\theta$, and $V_n(\theta,\alpha)=\pi_{\beta,\alpha}^{-1}(U_n(\beta,\gamma))$ at each stage where these supports are used. Use the original bijective schedule or the paper’s cofinal schedule, in which each pair is scheduled above every bound in $\Omega$.
    
    At each proper stage $\theta$, enumerate all regular real signed measure sequences $(\nu_n(\theta,\delta))_{n\in\mathbb N}$ with $\delta<\Omega$, supported on their corresponding $V_n(\theta,\theta)$, of total variation norm one and with positive Jordan mass at least $1/2$ at every index. A lift in $B_n(\theta,\delta,\alpha)$ is a regular real signed measure on $K_\alpha$ of total variation norm one whose pushforward under $\pi_{\theta,\alpha}$ is $\nu_n(\theta,\delta)$.
    
    The bookkeeping must satisfy Talagrand’s conditions A through G. For proper stages with $\omega\le\theta<\alpha<\Omega$ and $\delta<\alpha$, require $J(\theta,\delta,\alpha)\subseteq I(\theta,\alpha)$. The sets $N_0(\theta,\delta)$ and $N_1(\theta,\delta)$ are disjoint, and each meets $J(\theta,\delta,\alpha)$ infinitely. For $\alpha'\le\alpha$, both $I(\theta,\alpha)\setminus I(\theta,\alpha')$ and $J(\theta,\delta,\alpha)\setminus J(\theta,\delta,\alpha')$ are finite whenever the corresponding sets are defined. For every $\theta\le\xi<\alpha$, all sufficiently large $n\in I(\theta,\alpha)$ have the following property. Any two points of $V_n(\theta,\alpha)$ with the same projection to $K_\theta$ agree at coordinate $\xi$. For every choice of $\lambda_n\in B_n(\theta,\delta,\alpha)$ at all indices, the weak-star limit along $J(\theta,\delta,\alpha)$ exists. At every successor stage $\alpha=\alpha'+1$ scheduled by $\eta(\alpha')=(\theta,\delta)$, every choice of $\lambda_n\in B_n(\theta,\delta,\alpha)$ at all indices gives both infinitely many $n$ with $\lambda_n(Z_{\alpha'}\times\{1\})\ge 1/6$ and infinitely many $n$ with $\lambda_n(Z_{\alpha'}\times\{1\})=0$.
