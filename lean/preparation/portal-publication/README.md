# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hyman’s analytic continuation question for fixed Fourier modes of divisor power sums

## Original statement

    For $k>0$ real and $n\ge 1$, let $\sigma_k(n)=\sum_{d\mid n}d^k$ and $g_k(n)=\sigma_k(n)/n^k$. At a prime power, $g_k(p^a)=\sum_{j=0}^{a}p^{-jk}$. Fix a real frequency $\tau$ and a positive integer $N$. Define the normalized coefficient and rotated main term on the positive real axis by
    $$
    C_\tau^{\mathrm{real}}(k)=\frac{1}{1+i\tau k}
    \prod_p\left[\left(1-\frac1p\right)\sum_{a=0}^{\infty}\frac{g_k(p^a)^{i\tau}}{p^a}\right],
    \qquad
    M_{\tau,N}^{\mathrm{real}}(k)=e^{i\tau k\log N}C_\tau^{\mathrm{real}}(k).
    $$
    For complex $k$ with $\operatorname{Re} k>0$, use
    $$
    \begin{aligned}
    z_p(k)&=p^{-k},&
    L_{p,a}(k)&=\operatorname{Log}(1-z_p(k)^{a+1})-\operatorname{Log}(1-z_p(k)),\\
    E_{\tau,p}(k)&=1+\left(1-\frac1p\right)\sum_{a=1}^{\infty}
     \frac{e^{i\tau L_{p,a}(k)}-1}{p^a},\\
    C_\tau(k)&=\frac{\prod_p E_{\tau,p}(k)}{1+i\tau k},&
    M_{\tau,N}(k)&=e^{i\tau k\log N}C_\tau(k).
    \end{aligned}
    $$
    Are $C_\tau$ and $M_{\tau,N}$ holomorphic on $\operatorname{Re} k>0$ and, for every positive real $k$, equal respectively to $C_\tau^{\mathrm{real}}(k)$ and $M_{\tau,N}^{\mathrm{real}}(k)$? In Hyman’s base-ten digit modes $\tau=\ell\,2\pi/\log 10$ for $\ell\ge 1$.

## Source or original work

    James M. Hyman, Leading Digits of Divisor Sums: Explicit Oscillations and the Diophantine Discrepancy of d(n), arXiv:2612.00707v1 (1 December 2026), DOI 10.48550/arXiv.2612.00707. §9.3, p. 37, first question, “Can the formula be analytically continued to complex k?” The formulas are (1) in §1.2, p. 3, and (7) and (9) in §3.3, pp. 9–10, with the family defined in §3.2, p. 8.

## Definitions and assumptions

    Here $\operatorname{Log}$ is the principal complex logarithm, $\log$ on positive real numbers is the natural logarithm, and $p^{-k}=e^{-k\log p}$. The products range over primes. For each fixed $\tau$ and $N$, the question concerns the normalized coefficient in (1) and the main term in (7) at that $N$.
