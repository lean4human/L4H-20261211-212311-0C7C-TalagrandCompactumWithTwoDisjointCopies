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
    
    The bookkeeping must satisfy Talagrand’s conditions A through G. The bookkeeping sets are subsets of the natural numbers. For proper stages with $\omega\le\theta<\alpha<\Omega$ and $\delta<\alpha$, require $J(\theta,\delta,\alpha)\subseteq I(\theta,\alpha)$. The sets $N_0(\theta,\delta)$ and $N_1(\theta,\delta)$ are disjoint, and each meets $J(\theta,\delta,\alpha)$ infinitely. For $\alpha'\le\alpha$, both $I(\theta,\alpha)\setminus I(\theta,\alpha')$ and $J(\theta,\delta,\alpha)\setminus J(\theta,\delta,\alpha')$ are finite whenever the corresponding sets are defined. For every $\theta\le\xi<\alpha$, all sufficiently large $n\in I(\theta,\alpha)$ have the following property. Any two points of $V_n(\theta,\alpha)$ with the same projection to $K_\theta$ agree at coordinate $\xi$. For every choice of $\lambda_n\in B_n(\theta,\delta,\alpha)$ at all indices, the weak-star limit along $J(\theta,\delta,\alpha)$ exists. At every successor stage $\alpha=\alpha'+1$ scheduled by $\eta(\alpha')=(\theta,\delta)$, every choice of $\lambda_n\in B_n(\theta,\delta,\alpha)$ at all indices gives both infinitely many $n$ with $\lambda_n(Z_{\alpha'}\times\{1\})\ge 1/6$ and infinitely many $n$ with $\lambda_n(Z_{\alpha'}\times\{1\})=0$.

## Source attribution

Authors: Tomasz Kania, Jerzy Kąkol

Location: Section Eight, Problem Eight dot One, PDF page nineteen. The property is defined in Section One. The construction is specified in Sections Two and Four.

Michel Talagrand introduced the inverse-limit construction in his 1980 paper. Tomasz Kania and Jerzy Kąkol posed this question and proved in Theorem A that a particular realisation lacks the two-disjoint-copies property. The introduction credits Jerzy Kąkol, O. Kurka, and W. Śliwa for an earlier question about the two-disjoint-copies property of Talagrand’s compactum.

Previous manuscript commit: `0b8ecb867fa1f9bca085d9d3769fdd5fa9688f10`

## 中文题面

是否存在一个符合下述条件的 Talagrand 构造实现，使其最终紧空间 $T$ 具有双不交副本性质？具体而言，是否存在由 $T$ 的非空紧子集组成的序列 $(C_n)_{n\in\mathbb N}$，使得对每个 $n\in\mathbb N$，都有互不相交的子集 $A_n,B_n\subseteq C_n$，且 $C_{n+1}$ 分别与 $A_n$、$B_n$ 同胚？所有子集均取诱导拓扑。

## 中文假设

令 $\Omega=\omega_1$，并赋予 $2=\{0,1\}$ 离散拓扑。构造实现取非空闭子空间 $K_\alpha\subseteq 2^\alpha$，其中 $\omega\le\alpha\le\Omega$，各立方体均取乘积拓扑。对 $\omega\le\beta\le\alpha\le\Omega$，坐标限制 $\pi_{\beta,\alpha}\colon K_\alpha\to K_\beta$ 为满射。初始空间为 $K_\omega=2^\omega$。每个后继阶段满足 $K_{\alpha+1}=(Y_\alpha\times\{0\})\cup(Z_\alpha\times\{1\})$，其中 $Y_\alpha,Z_\alpha$ 为覆盖 $K_\alpha$ 的闭子集。在每个极限阶段 $\rho>\omega$，$K_\rho$ 恰由各先前坐标限制落入对应 $K_\alpha$ 的相容线程组成。最终空间为 $T=K_\Omega$。

在每个真阶段 $\beta$，将所有由两两不交的非空开闭子集组成的序列枚举为 $(U_n(\beta,\gamma))_{n\in\mathbb N}$，其中 $\gamma<\Omega$。真阶段共用一个取值于 $[\omega,\Omega)\times\Omega$ 的调度映射 $\eta$。若 $\eta(\theta)=(\beta,\gamma)$，则 $\beta,\gamma\le\theta$，且在使用这些支撑的各阶段有 $V_n(\theta,\alpha)=\pi_{\beta,\alpha}^{-1}(U_n(\beta,\gamma))$。调度可采用原构造的双射，也可采用论文所述的共尾版本。在共尾版本中，对每个指标对和每个小于 $\Omega$ 的界，都存在严格高于该界的调度阶段。

在每个真阶段 $\theta$，以 $\delta<\Omega$ 穷尽枚举正则实有符号测度序列 $(\nu_n(\theta,\delta))_{n\in\mathbb N}$。对每个 $n$，相应测度的全变差集中在 $V_n(\theta,\theta)$，全变差范数为一，约当分解的正部质量至少为 $1/2$。提升类 $B_n(\theta,\delta,\alpha)$ 由 $K_\alpha$ 上全变差范数为一、在 $\pi_{\theta,\alpha}$ 下推前等于 $\nu_n(\theta,\delta)$ 的正则实有符号测度组成。

构造数据须满足 Talagrand 的 A 至 G 条件。 这些条件中的指标集均为自然数集的子集。对满足 $\omega\le\theta<\alpha<\Omega$ 和 $\delta<\alpha$ 的指标，要求 $J(\theta,\delta,\alpha)\subseteq I(\theta,\alpha)$。集合 $N_0(\theta,\delta)$ 与 $N_1(\theta,\delta)$ 不交，且各自与 $J(\theta,\delta,\alpha)$ 的交集都是无限集。当 $\alpha'\le\alpha$ 时，只要对应集合已有定义，$I(\theta,\alpha)\setminus I(\theta,\alpha')$ 和 $J(\theta,\delta,\alpha)\setminus J(\theta,\delta,\alpha')$ 都是有限集。对每个 $\theta\le\xi<\alpha$，当 $n\in I(\theta,\alpha)$ 充分大时，$V_n(\theta,\alpha)$ 中投影到 $K_\theta$ 的像相同的任意两点，在坐标 $\xi$ 上也相同。对在所有指标处任取的 $\lambda_n\in B_n(\theta,\delta,\alpha)$，沿 $J(\theta,\delta,\alpha)$ 的弱星极限存在。对每个满足 $\alpha=\alpha'+1$、$\eta(\alpha')=(\theta,\delta)$ 的后继阶段，在所有指标处任取 $\lambda_n\in B_n(\theta,\delta,\alpha)$，满足 $\lambda_n(Z_{\alpha'}\times\{1\})\ge 1/6$ 的 $n$ 和满足 $\lambda_n(Z_{\alpha'}\times\{1\})=0$ 的 $n$ 都有无限多个。
