# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Coverage of even coprime gaps up to the preceding primorial’s maximum (Ziller’s conjecture)

## Original statement

    Prove or disprove Ziller’s conjecture that every integer $k>1$ satisfies
    $$h(k-1)\le N_{\min}(k).$$
    Equivalently, for every integer $k>1$, every positive even integer $t\le h(k-1)$ belongs to $G_k$.

## Source or original work

    Mario Ziller, On differences between consecutive numbers coprime to primorials, arXiv:2007.01808v1 (2020). Conjecture 4.1 in Section 4, printed and PDF p. 13.

## Definitions and assumptions

    Let $p_1=2<p_2<\cdots$ be the primes. For each integer $j\ge 1$, let $P_j=\prod_{i=1}^j p_i$ and write the integers in $[1,P_j-1]$ coprime to $P_j$ in increasing order as $a_{j,1},\ldots,a_{j,m_j}$, where $m_j=\varphi(P_j)$. The first entry is $1$ and the last is $P_j-1$. Define
    $$G_j=\{a_{j,i+1}-a_{j,i}:1\le i<m_j\}\cup\{2\},\qquad h(j)=\max G_j.$$
    Coprimality to $P_j$ depends only on the residue modulo $P_j$. The list of positive integers coprime to $P_j$ is therefore obtained by concatenating copies of this residue list shifted by $0,P_j,2P_j,\ldots$. The gap from the last entry of one copy to the first of the next is $(P_j+1)-(P_j-1)=2$. Thus the sequence of gaps repeats every $m_j$ gaps, and $G_j$ contains all its gap values. These gaps are positive and even because the coprime integers are strictly increasing and odd. For $j=1$ the residue list consists only of $1$, so $G_1=\{2\}$ and $h(1)=2$.
    
    Let $N_{\min}(j)$ be the greatest even integer $N\ge 2$ such that every positive even integer $t\le N$ lies in $G_j$.
