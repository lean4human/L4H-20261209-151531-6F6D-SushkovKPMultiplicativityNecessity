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

## Source attribution

Authors: Matvey Sushkov

Location: arXiv:2611.02795v1, §6, item 1, necessity clause, printed p. 29. The construction is equation (6.1), p. 28, and its Frobenius map is equation (2.15), p. 12.

Sushkov derives the hypergeometric 2D Toda tau function for multiplicative coefficients in §6, equations (6.1)–(6.4), and asks about necessity in item 1. The TrureTuring contributors refute necessity in the normalized H ≡ 1, N = 1 case in SushkovKPMultiplicativityRefutation.result, using the Frobenius image 1 + t₁. This case suffices to refute the general necessity implication.

Previous manuscript commit: `5fcfca75bd75f32497c90299f36d3d905b420d4a`

## 中文题面

在 Sushkov 的构造 (6.1) 中，固定有理权重 \(H(x)\equiv 1\) 及参数 \(N=1\)。对每个整数分拆 \(\nu\)（包括空分拆），任取复数 \(a_\nu\) 作为共轭类和 \(C_\nu\) 的系数，其中 \(C_\nu\) 是循环型为 \(\nu\) 的所有置换之和。在上述参数下，Frobenius 特征像为形式级数
\[
\tau(t)=\sum_{n\ge 0}\sum_{\nu\vdash n}\frac{a_\nu}{z_\nu}\,p_\nu,\qquad
p_\nu=\prod_{r\in\nu}p_r,\qquad p_j=j t_j.
\]
假设 \(\tau(0)=1\)，且 \(\tau\) 是 Kadomtsev–Petviashvili（KP）层级的 \(\tau\) 函数。是否必然存在同一族复数 \((b_j)_{j\ge 1}\)，使得
\[
a_\nu=\prod_{r\in\nu} b_r
\]每个整数分拆 $\nu$ 都满足该等式吗？

## 中文假设

记 \(m_j(\nu)\) 为部件 \(j\) 在 \(\nu\) 中的重数，并令 \(z_\nu=\prod_{j\ge 1} j^{m_j(\nu)}m_j(\nu)!\)。沿分拆部件的乘积计入重数。空乘积为一，因此 \(\tau(0)=1\) 即 \(a_\varnothing=1\)。形式级数按权重完备化，其中 \(p_j\)、\(t_j\) 和 \(s_j\) 的权重均为 \(j\)。

KP 条件要求形式双线性留数在每个输出权重均为零
\[
[z^{-1}]\ \tau(t-[z^{-1}])\tau(s+[z^{-1}])
  \exp\!\left(\sum_{j\ge 1}(t_j-s_j)z^j\right)=0,
\qquad [z^{-1}]_j=\frac{z^{-j}}{j}.
\]
这里 \(t\) 和 \(s\) 是两组独立的形式变量。乘积前的系数符号表示取 \(z^{-1}\) 的系数。在权重 \(d\)，只有满足 \(m+n=d+1\) 的输入权重对 \(m,n\) 有贡献。
