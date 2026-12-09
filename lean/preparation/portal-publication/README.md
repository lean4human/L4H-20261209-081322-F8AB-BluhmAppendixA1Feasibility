# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Feasibility of the explicit simplex-and-interval SDP tuple (Bluhm et al., Appendix A.1)

## Original statement

    Set $\gamma=4/(1+\sqrt{3})$. For a real angle $\theta$, take $X(\theta)=(X_1,X_2,X_3(\theta))$ with
    
    $$
    X_1=\operatorname{diag}(1,-2),\qquad
    X_2=\operatorname{diag}(-2,1),\qquad
    X_3(\theta)=\begin{pmatrix}
    \cos\theta&\sin\theta\\
    \sin\theta&-\cos\theta
    \end{pmatrix}.
    $$
    
    Define the first two blocks using $\beta(\theta)$.
    
    $$
    \begin{aligned}
    \beta(\theta)&=\sqrt{3}\sqrt{(6-4\sqrt{3})\sin\theta+6\cos\theta-4\sqrt{3}+13},\\
    C_1&=\left(\frac{1}{\sqrt{3}}-\frac12\right)\begin{pmatrix}1&1\\1&1\end{pmatrix},\\
    C_2(\theta)&=\frac1{12}\begin{pmatrix}
    3\cos\theta+8\sqrt{3}-9-\beta(\theta)&3\sin\theta-2\sqrt{3}+3\\
    3\sin\theta-2\sqrt{3}+3&-3\cos\theta+8\sqrt{3}-3-\beta(\theta)
    \end{pmatrix}.
    \end{aligned}
    $$
    
    Define the remaining four blocks by equation (47), writing $C_i$ and $X_3$ for their values at $\theta$.
    
    $$
    \begin{aligned}
    C_3&=-C_1-C_2+\tfrac12 X_3+\tfrac{\gamma}{2}I_2,\\
    C_4&=-C_1+\tfrac13 X_1+\tfrac13 X_2+\tfrac{\gamma}{3}I_2,\\
    C_5&=-C_2-\tfrac13 X_1+\tfrac{\gamma}{3}I_2,\\
    C_6&=C_1+C_2-\tfrac13 X_2-\tfrac12 X_3-\tfrac{\gamma}{6}I_2.
    \end{aligned}
    $$
    
    Is this specified tuple $(C_1,\ldots,C_6)$ feasible for SDP (37) at $X(\theta)$ and $\gamma$ for every $\theta\in[0,\pi/2]$? Feasibility requires $C_i\succeq 0$ in $M_2(\mathbb C)$ for every $i=1,\ldots,6$ and all four equalities below.
    
    $$
    \begin{aligned}
    C_1-2C_2+C_3+C_4-2C_5+C_6&=X_1,\\
    C_1+C_2-2C_3+C_4+C_5-2C_6&=X_2,\\
    C_1+C_2+C_3-C_4-C_5-C_6&=X_3,\\
    \sum_{i=1}^{6}C_i&=\gamma I_2.
    \end{aligned}
    $$

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita. Inclusion constants for free spectrahedra with applications to quantum incompatibility. arXiv:2512.17706v1 (19 December 2025). DOI 10.48550/arXiv.2512.17706. Appendix A.1, “Alternative point that is conjectured to be feasible,” pp. 57–58. See SDP (37), p. 33, Proposition 5.4, p. 34, and Eq. (47), p. 54.

## Definitions and assumptions

    The angle $\theta$ ranges over the real closed interval $[0,\pi/2]$. Square roots are the nonnegative real roots and $I_2$ is the $2\times2$ identity. The displayed blocks are real symmetric, viewed as Hermitian matrices over $\mathbb C$ for the semidefinite conditions.
