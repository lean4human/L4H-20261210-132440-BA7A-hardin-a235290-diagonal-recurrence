# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s conjecture on the eleven-lag recurrence for OEIS A235290

## Original statement

    For each positive integer $n$, let $a(n)$ count the indexed $(n+1)\times(n+1)$ arrays with entries in $\{0,1,2,3\}$ in which every contiguous $2\times 2$ block has diagonal and antidiagonal sums whose difference has absolute value $3$.
    
    Is the following recurrence valid over the integers for every $n\ge 12$?
    
    $$
    \begin{aligned}
    a(n)={}&4a(n-1)+23a(n-2)-92a(n-3)-200a(n-4)\\
    &+800a(n-5)+820a(n-6)-3280a(n-7)-1584a(n-8)\\
    &+6336a(n-9)+1152a(n-10)-4608a(n-11).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235290, Constant-stress square arrays (entry dated January 5, 2014). OEIS A235290 (bibkey hardin2014a235290), FORMULA, the line beginning “Empirical: a(n) = 4*a(n-1)”. The sequence name gives the block rule, OFFSET is 1,1, and COMMENTS identifies the diagonal of A235301.

## Definitions and assumptions

    For a contiguous block with top row $(u,v)$ and bottom row $(w,z)$, the condition is $\lvert(u+z)-(v+w)\rvert=3$. The sequence starts at $n=1$, so $n=12$ is the first left index for which all eleven lagged terms are defined.
