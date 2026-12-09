# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kubota–Sekido–Yoshino Question 4.11 on Grover periods of cubic graphs

## Original statement

    Let $A(G)$ be the set of directed edges obtained by giving each edge of $G$ both orientations. For $a\in A(G)$ write $o(a)$ for its origin, $t(a)$ for its terminus and $a^{-1}$ for its reversal. The complex Grover evolution matrix on $A(G)$ has entries
    
    $$
    U_{a,b}=
    \begin{cases}
      \dfrac{2}{\deg_G(t(b))}-1 & a=b^{-1},\\[4pt]
      \dfrac{2}{\deg_G(t(b))} & t(b)=o(a),\ a\ne b^{-1},\\[4pt]
      0 & t(b)\ne o(a).
    \end{cases}
    $$
    
    The period is the least positive integer $\tau$ with $U^\tau=I$. Does there exist an odd positive integer $\ell$ divisible by $3$ and a finite, simple, connected, undirected $3$-regular graph $G$ for which the period is exactly $2\ell$?

## Source or original work

    Sho Kubota, Hiroto Sekido and Kiyoto Yoshino, Regular graphs to induce even periodic Grover walks, arXiv:2307.13227v1, 25 July 2023. §4, Question 4.11 and the preceding paragraph after Theorem 4.10, p. 14. Graphs and the Grover evolution are defined in §§2.1–2.2, pp. 3–4.

## Definitions and assumptions

    The parameter $\ell$ is an odd positive integer with $3\mid\ell$. The graph $G$ is finite, simple, connected, undirected and $3$-regular.
