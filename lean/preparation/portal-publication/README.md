# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is rainbow total domination at least twice the domination number with five or more colors?

## Original statement

    Is it true that for every finite simple undirected graph $G$ and every integer $k\ge 5$, the rainbow total domination number satisfies
    
    $$\gamma_{k\mathrm{rt}}(G)\ge 2\gamma(G)?$$

## Source or original work

    Rija Erveš, Tadeja Kraner Šumenjak and Aleksandra Tepeh, article on rainbow total domination and a related conjecture. Bulletin of the Malaysian Mathematical Sciences Society, volume 49, article 62, 2026. DOI 10.1007/s40840-026-02060-2. Section Four, Concluding Remarks, Question One.

## Definitions and assumptions

    A set $D\subseteq V(G)$ is dominating if each vertex outside $D$ has a neighbor in $D$. The domination number $\gamma(G)$ is the minimum of $|D|$ over all dominating sets.
    
    Write $[k]=\{1,\ldots,k\}$ and let $N_G(v)$ be the open neighborhood of $v$. A $k$-rainbow total dominating function assigns a subset $f(v)\subseteq [k]$ to each vertex. If $f(v)=\varnothing$, then $\bigcup_{u\in N_G(v)} f(u)=[k]$. If $f(v)=\{i\}$, there is a neighbor $u\in N_G(v)$ with $i\in f(u)$. A label with at least two colors imposes no further condition. The number $\gamma_{k\mathrm{rt}}(G)$ is the minimum weight $\sum_{v\in V(G)}|f(v)|$ over all such functions.
