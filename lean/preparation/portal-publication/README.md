# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is multiplicativity necessary for a KP tau function at H ≡ 1, N = 1? (Sushkov, §6, item 1)

## Original statement

    In Sushkov’s construction (6.1), fix the rational weight \(H(x)\equiv 1\) and \(N=1\). For every integer partition \(\nu\), including the empty partition, choose a complex coefficient \(a_\nu\) of the class sum \(C_\nu\) of permutations of cycle type \(\nu\). At this choice of \(H\) and \(N\), the Frobenius image is the formal series
    \[
    \tau(t)=\sum_{n\ge 0}\sum_{\nu\vdash n}\frac{a_\nu}{z_\nu}\,p_\nu,\qquad
    p_\nu=\prod_{r\in\nu}p_r,\qquad p_j=j t_j.
    \]
    If \(\tau(0)=1\) and \(\tau\) is a tau function of the Kadomtsev–Petviashvili (KP) hierarchy, must there exist a single family \((b_j)_{j\ge 1}\) of complex numbers such that
    \[
    a_\nu=\prod_{r\in\nu} b_r
    \qquad\text{for every integer partition }\nu?
    \]

## Source or original work

    Matvey Sushkov, Correlators of the Jacobi Unitary Ensemble on a General Interval and Hurwitz Numbers, arXiv:2611.02795v1 (2026), DOI 10.48550/arXiv.2611.02795. §6, item 1, necessity clause, printed p. 29. The construction is equation (6.1), p. 28, and its Frobenius map is equation (2.15), p. 12.

## Definitions and assumptions

    Write \(m_j(\nu)\) for the multiplicity of \(j\) in \(\nu\) and \(z_\nu=\prod_{j\ge 1} j^{m_j(\nu)}m_j(\nu)!\). Products over parts include repetitions. The empty product is one, so \(\tau(0)=1\) means \(a_\varnothing=1\). The formal series is completed by weight, with \(p_j\), \(t_j\), and \(s_j\) of weight \(j\).
    
    The KP condition is the vanishing in every output weight of the formal bilinear residue
    \[
    [z^{-1}]\ \tau(t-[z^{-1}])\tau(s+[z^{-1}])
      \exp\!\left(\sum_{j\ge 1}(t_j-s_j)z^j\right)=0,
    \qquad [z^{-1}]_j=\frac{z^{-j}}{j}.
    \]
    Here \(t\) and \(s\) are independent sequences of indeterminates. The coefficient notation outside the product extracts the coefficient of \(z^{-1}\). For weight \(d\) only pairs of input weights \(m,n\) with \(m+n=d+1\) contribute.
