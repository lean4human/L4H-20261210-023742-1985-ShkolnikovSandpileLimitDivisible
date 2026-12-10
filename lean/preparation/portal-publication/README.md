# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shkolnikov’s divisibility question for the direct limit of rectangular sandpile groups

## Original statement

    Is the direct limit of rectangular sandpile groups under Shkolnikov’s signed reflection embeddings divisible? The equivalent finite-stage assertion is that for every pair of positive integers $p,q$, every sandpile function $f$ on $\Gamma(p,q)$, and every positive integer $k$, there exist positive integers $m,n$ and a sandpile function $g$ on $\Gamma(mp,nq)$ such that
    $$k\,g=\iota_{p,q}^{m,n}(f).$$
    The equality is pointwise on $\mathbb Z^2$, and $k\,g$ is the sum of $k$ copies of $g$.

## Source or original work

    Mikhail Shkolnikov, Algebraic Limits of Sandpiles, arXiv:2506.09912v3 (2 September 2025), DOI 10.48550/arXiv.2506.09912. §3, p. 10, first paragraph after Proposition 5, at “one may expect that it is a rational subtorus or a divisible group”. The model is in Remark 1, p. 3, and the rectangular maps are on pp. 7–8.

## Definitions and assumptions

    For positive integers $a,b$, set $\Gamma(a,b)=((0,a)\times(0,b))\cap\mathbb Z^2$. A sandpile function on $\Gamma(a,b)$ is a function $h\colon\mathbb Z^2\to\mathbb R/\mathbb Z$ that vanishes off $\Gamma(a,b)$ and satisfies, at every $(x,y)\in\Gamma(a,b)$,
    $$4h(x,y)=h(x-1,y)+h(x+1,y)+h(x,y-1)+h(x,y+1).$$
    
    For $(x,y)\in\Gamma(mp,nq)$, put $i=\lfloor x/p\rfloor$ and $j=\lfloor y/q\rfloor$. Write $u_p(x)=x-ip$ for even $i$ and $u_p(x)=(i+1)p-x$ for odd $i$. Define $u_q(y)$ by the same rule using $q,y,j$. Then
    $$\iota_{p,q}^{m,n}(f)(x,y)=(-1)^{i+j} f(u_p(x),u_q(y)).$$
    The image function is zero off $\Gamma(mp,nq)$.
