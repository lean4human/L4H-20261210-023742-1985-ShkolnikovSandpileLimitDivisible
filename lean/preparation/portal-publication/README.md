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

## Source attribution

Authors: Mikhail Shkolnikov

Location: §3, p. 10, first paragraph after Proposition 5, at “one may expect that it is a rational subtorus or a divisible group”. The model is in Remark 1, p. 3, and the rectangular maps are on pp. 7–8.

On p. 10, Shkolnikov credits Moritz Lang and Mikhail Shkolnikov’s Sandpile monomorphisms and limits (reference [7]) with showing that this limit contains elements of every finite order.

Previous manuscript commit: `0f585d0fa19869e1f32c443419428c28820e04b2`

## 中文题面

在 Shkolnikov 定义的带符号反射嵌入下，矩形沙堆群的直极限是否可除？相应的有限阶段命题要求，对任意正整数 $p,q$、任意 $\Gamma(p,q)$ 上的沙堆函数 $f$ 和任意正整数 $k$，存在正整数 $m,n$ 及 $\Gamma(mp,nq)$ 上的沙堆函数 $g$，满足下式。

$$k\,g=\iota_{p,q}^{m,n}(f)$$

等式在 $\mathbb Z^2$ 上逐点成立，$k\,g$ 表示 $k$ 个 $g$ 之和。
