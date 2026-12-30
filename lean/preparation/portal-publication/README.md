# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Logarithmic gap between cycle packing and vertex deletion in nonplanar graphs

## Original statement

    There exist real constants $0<a\le b$ such that for every integer $N\ge 0$ there is a finite simple undirected nonplanar graph $G$ with $k=cp(G)\ge\max\{2,N\}$ and $ak\log k\le cc(G)\le bk\log k$.

## Source or original work

    Erdős and Pósa established the order of the extremal function for general graphs. The planar bound of Chen, Fu and Shih excludes planar witnesses for sufficiently large packing numbers. Planarity uses the standard plane drawing convention. The Lean definitions follow @pyaf in Open Math Agents, with the IsPlanar encoding by @sntntHb.

## Definitions and assumptions

    Here $cp(G)$ is the maximum number of pairwise vertex-disjoint simple cycles and $cc(G)$ is the minimum number of vertices whose deletion leaves a forest. The logarithm is natural. A plane drawing uses distinct vertex positions and simple arcs whose interiors avoid all vertices and one another. A nonplanar graph admits no such drawing.
