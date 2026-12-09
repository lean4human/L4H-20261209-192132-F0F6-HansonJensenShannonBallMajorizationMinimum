# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanson’s question on majorization minima in square-root Jensen–Shannon balls

## Original statement

    Let $\Delta_d=\{p\in\mathbb R^d:p_i\ge 0\ (1\le i\le d),\ \sum_{i=1}^d p_i=1\}$ for every integer $d\ge 1$.
    For $p,q\in\Delta_d$, define the Jensen–Shannon divergence in bits by
    $$
    J_2(p,q)=\frac12\sum_{i=1}^d
    \left[p_i\log_2\!\left(\frac{2p_i}{p_i+q_i}\right)
    +q_i\log_2\!\left(\frac{2q_i}{p_i+q_i}\right)\right].
    $$
    The closed square-root Jensen–Shannon ball of radius $\varepsilon>0$ is
    $$
    B_\varepsilon(p)=\{q\in\Delta_d:\sqrt{J_2(p,q)}\le\varepsilon\}.
    $$
    Write $x^\downarrow$ for the coordinates of $x$ sorted in decreasing order. The relation $r\prec q$ means
    $$
    \sum_{i=1}^k r_i^\downarrow\le\sum_{i=1}^k q_i^\downarrow
    \quad(1\le k<d),
    \qquad
    \sum_{i=1}^d r_i^\downarrow=\sum_{i=1}^d q_i^\downarrow.
    $$
    For every $d\ge 1$, every center $p\in\Delta_d$ and every $\varepsilon>0$, does there exist an $r\in B_\varepsilon(p)$ with $r\prec q$ for every $q\in B_\varepsilon(p)$?

## Source or original work

    Eric P. Hanson, Entropic Continuity Bounds & Eventually Entanglement-Breaking Channels, PhD thesis, University of Cambridge, April 2020, arXiv:2010.02408v1, 6 October 2020. Chapter 8, Question 1, square-root Shannon–Jensen clause, printed p. 171 (PDF p. 187).

## Definitions and assumptions

    Coordinates may vanish. Each weighted logarithm is defined as zero when its own weight is zero, including when both coordinates vanish. The Lean target uses the natural-log divergence $J=(\ln 2)J_2$ and the threshold $t=\varepsilon^2\ln 2$.
