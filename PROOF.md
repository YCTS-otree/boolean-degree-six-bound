# A defect bound for fully sensitive Boolean sextics

Mathematical certificate BC-001 · 2026-12-13. The proof needs no Newton-profile enumeration. It uses the published computer-assisted extremal number in the last paragraph.

**Theorem.** Every Boolean function of real multilinear degree at most six has block sensitivity at most 19. Consequently the maximum sensitivity at degree at most six is either 18 or 19.

**Reduction.** At a point with twenty pairwise disjoint sensitive blocks substitute a common fresh bit for each coordinate of a block, complemented if its original value was one. Fix the remaining coordinates to their original values and complement the output if necessary. Multilinearizing powers cannot increase degree. This gives a function on 20 bits with $f(0)=0$ and $f(e_i)=1$. Conversely sensitivity is bounded by block sensitivity for each function. The lower example is NAE on three disjoint Kushilevitz gates, of exact degree six and sensitivity 18 at zero.

## 1. The two endpoint identities

Use signs $\chi_i=1-2x_i$ and write
$$64f=\sum_{|S|\le6}a_S\chi_S,\qquad B_j=\sum_{|S|=j}a_S,\qquad t=B_0.$$
Möbius inversion gives integer monomial coefficients. Substituting $x_i=(1-\chi_i)/2$ shows $a_S\in\mathbb Z$. Orthogonality and $f^2=f$ give $\sum a_S^2=64t$. A monomial on $T$ has coefficient
$$m_T=(-2)^{|T|}\sum_{S\supseteq T}a_S/64.$$

Write $F_k$ for the number of ones on layer $k$, $D=190-F_2$, $u=F_{20}$ and $r=20-F_{19}$. The sums of monomial coefficients on levels zero, one and two are $0,20,F_2-380$. Thus
$$\sum B_j=0,\quad\sum jB_j=-640,\quad\sum \binom j2 B_j=-16(190+D).$$
At the opposite pole,
$$\sum(-1)^jB_j=64u,\qquad \sum (-1)^j(20-2j)B_j=64(20-r).$$
The second identity counts the effect of changing each of the twenty bits once from all ones.

For $j=0,\ldots,6$ set
$$p_j=-7+7j/2-\binom j2+(7/2-j){\bf1}_{j\text{ odd}}=(-7,-1,-1,1,1,-1,-1)_j.$$
The odd totals are $-32u$ and $-320u-16r$ for the zeroth and first moments. Substitution gives
$$0\le L:=\sum_{S\ne\varnothing}a_S(a_S-p_{|S|})
=(t-25)(32-t)-16D-208u-16r.$$
Each summand is nonnegative by integrality. The quadratic product is at most 12 on integers, hence $D=u=r=0$, $25\le t\le32$. In particular every pair has value one.

Now $x\mapsto f(1-x)$ has the same normalization, mean and degree bound. Its coefficients are $(-1)^{|S|}a_S$. Averaging both slack identities bounds $\sum_{|S|\text{ odd}}|a_S|\le\sum_{|S|\text{ odd}}a_S^2\le12$. Therefore $64|f(x)-f(1-x)|\le24$. The outputs are integers, so $f$ is antipodally invariant and all odd coefficients vanish.

## 2. A hypergraph with a bounded deletion cost

The remaining three equations give
$$B_2=-3t-40,\quad B_4=400+3t,\quad B_6=-360-t.$$
For a triple $T$, Möbius inversion gives $m_T=f(1_T)$ because pairs and singletons have value one. Thus $F_3=-(4B_4+20B_6)/8=700+t$. The 3-graph $A$ of zero triples has $1140-F_3=440-t$ edges.

Write $b_Q=a_Q$ on four-sets, $c_H=-a_H$ on six-sets and $z_Q=|\{T\in A:T\subset Q\}|$. Quartic Möbius inversion and the coefficient identity give
$$b_Q-\sum_{H\supset Q}c_H=4m_Q=4(f(1_Q)+z_Q-2).$$
For $z_Q>2$ subtract one from both sides and use $4(z_Q-2)-1\ge3(z_Q-2)$. Thus in every case
$$3(z_Q-2)_+\le(b_Q-1)_++\sum_{H\supset Q}(-c_H)_+.$$
For an integer $v$, both $(v-1)_+$ and $(-v)_+$ are bounded by $v(v-1)/2$. Each $H$ contains fifteen four-sets. Since the fourth and sixth levels contribute $\sum b_Q(b_Q-1)+\sum c_H(c_H-1)\le L$, the total cost $J=\sum_Q(z_Q-2)_+$ satisfies $6J\le15L$.

For each four-set mark any $(z_Q-2)_+$ of its zero triples. Delete the union of the marked edges. At most $J$ edges disappear, and every four vertices now span at most two edges. The remaining edge count is at least
$$440-t-\tfrac52(t-25)(32-t)\ \ge\ 381,$$
with the minimum at integer $t=29$. This includes the cost of two deletions when $z_Q=4$.

## 3. Contradiction and scope

[Markström and Talbot (2010), Figure 1](https://doi.org/10.1002/jcd.20223) give $\mathrm{ex}(20,K_4^-)<377$ in the unrestricted problem. Even their entry $\mathrm{ex}(19,K_4^-)=322$ suffices since $17\cdot381>20\cdot322$ by counting induced graphs after one deletion. The two-colourable problem in their Figure 2 is not used. The bounds are also reported in [Balogh, Lidický, Pfender and Volec, Hexagon 2612.00285v2, §9.1](https://hexagonmath.org/pdf/2612.00285v2#page=21). Their stronger general theorem is unnecessary. This proves the claim.

This is a written proof with a published external finite result. Our programs check the internal arithmetic independently. We did not reproduce the external enumeration. The argument neither excludes nineteen nor constructs a function on nineteen bits. The inference for block sensitivity uses the standard reduction, not a claim of equality of the two measures pointwise. Attribution and Lean coverage are separate in README.md.
