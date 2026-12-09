# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Manju–Sharma Conjecture 4.3 on the determinant of multiplication by a difference of prime-power roots of unity

## Original statement

    Manju and Sharma conjecture that for every choice of the data below the multiplication matrix \(A\) satisfies
    \[
    |\det A|=p^{\,p^{e_1}}.
    \]
    Equivalently, its determinant is \(\pm p^{\,p^{e_1}}\), as in the paper.

## Source or original work

    Praveen Manju and Rajendra Kumar Sharma, Twisted Derivations in Algebraic Number Fields, arXiv:2412.03507v2 (9 April 2026), §4.2, Conjecture 4.3, p. 20.

## Definitions and assumptions

    Let \(p\) be any prime and \(k\ge 2\) an integer. Put \(n=p^k\) and \(N=p^{k-1}(p-1)\). Let \(\zeta\) be a primitive \(n\)-th root of unity, \(K=\mathbb Q(\zeta)\), and \(\mathcal O_K=\mathbb Z[\zeta]\) the ring of integers of \(K\), with the ordered integral power basis \(1,\zeta,\ldots,\zeta^{N-1}\).
    
    Let \(\sigma,\tau\) be distinct nonzero \(\mathbb Z\)-algebra endomorphisms of \(\mathcal O_K\), with \(\sigma(\zeta)=\zeta^u\) and \(\tau(\zeta)=\zeta^v\), where \(0\le u<v<n\) and \(\gcd(u,n)=\gcd(v,n)=1\). Write \(v-u=p^{e_1}m\) with integers \(e_1\ge 0\), \(m>0\), and \(p\nmid m\).
    
    Let \(A=(a_{ij})_{0\le i,j<N}\) be the matrix of multiplication by \(\tau(\zeta)-\sigma(\zeta)\) in this basis. Thus its \(j\)-th column is specified by
    \[
    \zeta^j\bigl(\tau(\zeta)-\sigma(\zeta)\bigr)=\sum_{i=0}^{N-1}a_{ij}\zeta^i.
    \]
