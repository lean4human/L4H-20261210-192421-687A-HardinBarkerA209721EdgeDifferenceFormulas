# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin–Barker recurrence and generating function for OEIS A209721

## Original statement

    For each integer $n\ge 1$, let $a(n)$ be one quarter of the number of $(n+1)\times3$ arrays with entries in $\{0,1,2\}$ such that every adjacent $2\times2$ subarray has four pairwise distinct signed clockwise edge differences. In a square whose top row is $p,q$ and bottom row is $r,s$, these differences are $q-p$, $s-q$, $r-s$ and $p-r$.
    
    Show that for every integer $n\ge4$,
    $$
    a(n)=a(n-1)+2a(n-2)-2a(n-3).
    $$
    Show also that the ordinary generating function is
    $$
    A(x)=\sum_{n\ge1}a(n)x^n=\frac{x(3+x-5x^2)}{(1-x)(1-2x^2)}
    $$
    in $\mathbb{Q}[[x]]$.

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A209721, revision 43 (15 July 2022), %N, %O and both empirical %F lines. The generating-function line credits Colin Barker on 23 March 2012.

## Definitions and assumptions

    Rows and columns are labelled, and each admissible array is counted once. Edge differences are taken in $\mathbb{Z}$ and the count is divided by four in $\mathbb{Q}$. The displayed series has coefficient zero at degree zero and coefficient $a(n)$ at each positive degree $n$. Its denominator has degree-zero coefficient one and is invertible as a formal series.
