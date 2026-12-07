# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hausmann’s Question 5.1 on weighted and unweighted worst-case Max Cut ratios

## Original statement

    For each odd integer $g\ge 5$, let $\mathcal G_g$ be the class of finite simple graphs with at least one edge and maximum degree at most three in which every odd cycle has length at least $g$. This includes bipartite graphs with at least one edge and maximum degree at most three.
    
    For $G\in\mathcal G_g$, let $\operatorname{mc}(G)$ be the maximum number of edges crossing a cut of $G$. For a nonnegative edge weighting $w:E(G)\to[0,\infty)$, let $w(G)=\sum_{e\in E(G)}w(e)$ and let $\operatorname{mc}(G,w)$ be the maximum total weight of edges crossing a cut. Each maximum ranges over all partitions of the vertices into two sides.
    
    Define
    $$
    b_g^{\mathrm{unw}}=\inf_{G\in\mathcal G_g}\frac{\operatorname{mc}(G)}{|E(G)|},
    \qquad
    b_g^{\mathrm{wt}}=\inf_{G\in\mathcal G_g}
      \inf_{\substack{w:E(G)\to[0,\infty)\\w(G)>0}}
      \frac{\operatorname{mc}(G,w)}{w(G)}.
    $$
    
    For every odd integer $g\ge 5$, is $b_g^{\mathrm{wt}}=b_g^{\mathrm{unw}}$?

## Source or original work

    Will Hausmann, Weighted Max Cut in Subcubic Graphs, arXiv:2611.05178v1 (3 November 2026), §5, Question 5.1 and its preceding definitions. The graph and cut conventions are in §1.

## Definitions and assumptions

    The parameter $g$ is an odd integer at least five. Both infima use the same class of finite simple graphs with at least one edge, degree at most three at every vertex, and no odd cycle shorter than $g$. Edge weights may be zero individually, and their sum must be strictly positive.
