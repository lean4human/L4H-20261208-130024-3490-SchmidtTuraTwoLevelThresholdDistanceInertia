# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schmidt–Tura Conjecture 8.3 on positive distance eigenvalues of two-level threshold graphs

## Original statement

    Let $D$ be the shortest-path distance matrix of a connected two-level threshold graph with signature $(t_1,s_1,t_2,s_2)$. Prove that $D$ has at least two strictly positive eigenvalues, counted with multiplicity, if and only if the signature is coordinatewise greater than or equal to at least one of the following quadruples.
    
    $$
    \begin{gathered}
    (1,1,1,9),\quad (1,1,2,4),\quad (1,1,3,3),\quad (1,2,1,7),\quad (1,3,1,6),\\
    (1,5,1,5),\quad (2,1,1,5),\quad (3,1,1,3),\quad (3,3,1,1),\quad (4,2,1,1),\\
    (5,1,1,2),\quad (5,1,5,1),\quad (6,1,3,1),\quad (7,1,2,1),\quad (9,1,1,1).
    \end{gathered}
    $$
    
    The quadruples are pairwise incomparable, so the criterion gives exactly the minimal signatures in the $h=2$ case of Problem 8.2.

## Source or original work

    Dionatan R. Schmidt and Fernando C. Tura. The inertia of the distance matrix of threshold graphs. arXiv:2612.02794v1 (1 December 2026). §8, p. 19, Conjecture 8.3 and the two-level case of Problem 8.2. The authors establish sufficiency and find the fifteen minimal signatures within the search region where every coordinate is at most 22. The unrestricted necessity assertion is conjectural in this version.

## Definitions and assumptions

    The four parameters $t_1,s_1,t_2,s_2$ are arbitrary positive integers. The creation sequence is $0^{t_1}1^{s_1}0^{t_2}1^{s_2}$. A $0$ adds a vertex with no neighbors among earlier vertices and a $1$ adds a vertex adjacent to every earlier vertex. The first vertex is recorded as $0$. The last block is nonempty, so the graph is connected. In Lean, $(a,b,c,d)=(t_1,s_1,t_2,s_2)$.
