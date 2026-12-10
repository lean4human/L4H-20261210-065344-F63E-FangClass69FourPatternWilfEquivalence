# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wilf equivalence of the four Class 69 mesh patterns

## Original statement

    Show that the four Class 69 mesh patterns are pairwise Wilf-equivalent. For every integer $n\ge 0$ and every $a,b\in\{0,1,2,3\}$, the asserted equality is
    
    $$
    \lvert S_n(p_a)\rvert=\lvert S_n(p_b)\rvert.
    $$

## Source or original work

    Qi Fang, Shishuo Fu, Sergey Kitaev, Haijun Li, Xinyu Su and Ziyao Sun, On mesh patterns of short length: Equidistribution and enumeration, arXiv:2606.14367v1 (12 June 2026). §1, p. 3, Remark 1.5 after Corollary 1.4, with the Class 69 diagrams in Remark 1.3. Page 2 defines Wilf equivalence. Section 2, Definition 2.1 (p. 5) specifies the shaded-cell convention. The opening of the concluding remarks (p. 17) states the implication from equidistribution. For the later written solution, see Z.-R. Zhang and H. Zhao, The last distribution-equivalence class of mesh patterns of length 2, arXiv:2607.04111v1 (2026). Theorem 1.1 establishes Class 69 equidistribution on all permutations. Taking the exact occurrence count to be $0$ gives the Wilf equivalence in Remark 1.5.

## Definitions and assumptions

    Let $S_n$ be the set of all permutations of $\{1,\ldots,n\}$, with the empty permutation at $n=0$. The four Class 69 mesh patterns are $p_a=(12,R_a)$, indexed by $a\in\{0,1,2,3\}$, with the following shaded cells. A cell is indexed by the coordinates of its lower-left corner.
    
    $$
    \begin{aligned}
    R_0&=\{(1,2),(1,1),(2,1),(0,0)\},\\
    R_1&=\{(2,2),(0,1),(1,1),(1,0)\},\\
    R_2&=\{(0,2),(1,1),(2,1),(1,0)\},\\
    R_3&=\{(1,2),(0,1),(1,1),(2,0)\}.
    \end{aligned}
    $$
    
    In $\pi\in S_n$, a pair of positions $i<j$ is an occurrence of $p_a$ if and only if $\pi_i<\pi_j$ and every other point $(r,\pi_r)$ lies in a cell outside $R_a$. The cell of such a point has coordinates
    
    $$
    \bigl(\lvert\{u\in\{i,j\}:u<r\}\rvert,\ 
          \lvert\{u\in\{i,j\}:\pi_u<\pi_r\}\rvert\bigr).
    $$
    
    Write $S_n(p_a)$ for the permutations in $S_n$ with no occurrence of $p_a$.
