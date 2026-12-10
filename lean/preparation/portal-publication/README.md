# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s common tenth-order recurrence conjecture for OEIS A235301

## Original statement

    For positive integers $h,w$, let $T(h,w)$ count the indexed $(h+1)\times(w+1)$ arrays with entries in $\{0,1,2,3\}$ for which every contiguous $2\times2$ block $\begin{smallmatrix} a&b\\c&d \end{smallmatrix}$ satisfies $|(a+d)-(b+c)|=3$.
    
    With signed lag coefficients $(c_1,\ldots,c_{10})=(3,17,-57,-86,372,76,-972,360,864,-576)$, Hardin conjectured that both identities below hold for every integer $k\ge 1$ and $n\ge 11$.
    
    $$
    \begin{aligned}
    T(n,k)&=\sum_{j=1}^{10} c_j\,T(n-j,k),\\
    T(k,n)&=\sum_{j=1}^{10} c_j\,T(k,n-j).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235301 (entry dated 5 January 2014). A235301, NAME, OFFSET and FORMULA opening and final lines (revision 7, 18 June 2022). A235292, FORMULA (revision 10, 18 June 2022), gives the signed coefficients for column 2.

## Definitions and assumptions

    Each array is counted with its row and column indices. The recurrence is an identity over the integers and the first window in either direction uses indices $1$ through $11$.
