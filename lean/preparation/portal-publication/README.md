# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Łuczak–Polcyn–Reiher Conjecture 5.2 on finite forbidden induced subgraphs for maximal triangle-free D₄ graphs

## Original statement

    Does there exist a finite family $\mathcal{F}$ of finite simple graphs such that for every finite edge-maximal triangle-free simple graph $G$ with at least two vertices,
    
    $$
    G\text{ has }\mathcal{D}_4
    \quad\Longleftrightarrow\quad
    \forall F\in\mathcal{F},\; G\text{ contains no induced copy of }F.
    $$

## Source or original work

    Tomasz Łuczak, Joanna Polcyn and Christian Reiher, Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1 (15 June 2024), DOI 10.48550/arXiv.2406.10745. §5.1 (Finite graphs), Conjecture 5.2, printed and PDF p. 37. Definition 1.1 gives the sequence property on p. 3.

## Definitions and assumptions

    All graphs are undirected and simple. Edge-maximal triangle-free means that $G$ is triangle-free and adding any missing edge on the same vertex set creates a triangle. The family may be empty and its members may have zero vertices. An induced copy of $F$ in $G$ is an injective vertex map preserving and reflecting adjacency.
    
    By Definition 1.1, $G$ has property $\mathcal{D}_4$ exactly when, for each $j\in\{1,2,3,4\}$ and each sequence $(x_1,\ldots,x_{3j})$ of vertices of $G$, there is a vertex $y\in V(G)$ such that
    
    $$
    \bigl|\{i\in\{1,\ldots,3j\}:\{x_i,y\}\in E(G)\}\bigr|\ge j+1.
    $$
    
    Repeated vertices are allowed and each adjacent position is counted.
