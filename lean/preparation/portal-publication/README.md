# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Avan–Frappat–Ragoucy Conjecture 5.2 on the Camassa–Holm peakon transfer expansion

## Original statement

    Prove Conjecture 5.2 and determine all its expansion coefficients. There is a rational coefficient family $a_j(k_1,\ldots,k_j)$, indexed by partitions $k_1\ge\cdots\ge k_j>0$ of positive integers $m=k_1+\cdots+k_j$, independent of the matrix size and all peakon and spectral parameters, such that for every $m\ge1$ and every choice of the data in the assumptions,
    $$
    \tau_m(z):=\operatorname{tr}(L(z)^m)
    =\sum_{j=1}^{m}\Lambda(z)^j
    \sum_{\substack{k_1\ge\cdots\ge k_j>0\\k_1+\cdots+k_j=m}}
    a_j(k_1,\ldots,k_j)\prod_{i=1}^{j}h^{(k_i)}.
    $$
    Specifically, the coefficients can be chosen as
    $$
    a_j(k_1,\ldots,k_j)=\frac{m(j-1)!}{\left(\prod_{i=1}^{j} k_i\right)\left(\prod_{r\in\{k_1,\ldots,k_j\}} e_r!\right)},
    \qquad e_r=\#\{i:k_i=r\},
    $$
    where the second product is over distinct part sizes. They satisfy the prescribed values
    $$
    a_1(m)=1,\qquad a_m(1,\ldots,1)=1,\qquad
    a_{j+1}(m-j,\underbrace{1,\ldots,1}_{j})=\frac{m}{m-j}\quad(0\le j<m-1).
    $$

## Source or original work

    J. Avan, L. Frappat and E. Ragoucy, Quadratic Poisson brackets for the Camassa–Holm peakons, arXiv:2512.11066v3 (29 June 2026), J. Phys. A 59, 245202 (2026), DOI 10.1088/1751-8121/ae7683. §5.3, Conjecture 5.2, equations (5.20)–(5.21), PDF p. 15. The undetermined coefficients are requested in the sentence immediately following (5.21).

## Definitions and assumptions

    Let $N\in\mathbb N$ be the matrix size, $q_1,\ldots,q_N\in\mathbb R$ the peakon positions, $w_1,\ldots,w_N\in\mathbb C$ the factorized weights, and $\nu,\gamma,z\in\mathbb C$ the parameters with $2z+\gamma\ne0$. For the usual nonnegative momenta $p_i$, take $w_i=\sqrt{p_i}$, so $\sqrt{p_i p_j}=w_iw_j$. The source's matrix entries (2.1)–(2.3) then have the form
    $$
    \begin{aligned}
    \theta_{ij}&=\tfrac{\nu}{2}(q_i-q_j),\\
    A_{ij}&=w_iw_j\sinh(\theta_{ij}),\\
    T_{ij}&=w_iw_j\cosh(\theta_{ij}),\\
    S_{ij}&=\operatorname{sgn}(q_i-q_j)A_{ij},
    \end{aligned}
    $$
    where $\operatorname{sgn}(0)=0$. Define the spectral functions and Lax matrix by
    $$
    \Lambda(z)=\frac{z^2-1}{2z+\gamma},\qquad
    \xi(z)=\frac{z^2+\gamma z+1}{2z+\gamma},\qquad
    L(z)=S+\Lambda(z)T+\xi(z)A.
    $$
    For every positive integer $k$, put
    $$
    h^{(k)}=k\operatorname{tr}\bigl((T+\tfrac{\gamma}{2}A)(S+A)^{k-1}\bigr).
    $$
    This is the factorized-weight formulation of the source, allowing coincident and unordered positions, arbitrary complex weights and parameters, and even $N=0$. The paper normally assumes $N\ge1$ and $\gamma\ne\pm2$ for the nondegenerate model.
