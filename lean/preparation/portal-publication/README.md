# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cameron et al. Question 6.1 on the fort number as a lower bound for maximum nullity

## Original statement

    Let $G$ be a finite simple undirected graph. A fort of $G$ is a nonempty vertex set $F$ such that each vertex outside $F$ has either zero or at least two neighbors in $F$. Let $\mathrm{ft}(G)$ be the largest size of a family of pairwise disjoint forts.
    
    For an ordering of the vertices, let $\mathcal{S}(G)$ consist of the real symmetric matrices $A$ indexed by the vertices such that, for distinct vertices $i,j$, $A_{ij}\ne 0$ if and only if $i$ and $j$ are adjacent. The diagonal is arbitrary. Define
    $$
    M(G)=\max_{A\in\mathcal{S}(G)}\dim_{\mathbb R}\ker A.
    $$
    Is $M(G)\ge \mathrm{ft}(G)$ for every $G$?

## Source or original work

    Thomas R. Cameron, Leslie Hogben, Franklin H. J. Kenter, Seyed Ahmad Mojallal, and Houston Schuerger. Forts, (fractional) zero forcing, and Cartesian products of graphs. §6.2, Question 6.1, first inequality, p. 23 of arXiv:2310.17904v3. The same subquestion appears on p. 19 of v1 and v2.

## Definitions and assumptions

    $G$ ranges over all finite simple undirected graphs. The empty graph has $\mathrm{ft}(G)=M(G)=0$.
