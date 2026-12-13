# Independent Walsh certificate for the twenty-input obstruction

This check was developed from the candidate statement without reading the first profile engine. It uses a Fourier dual and rational elimination rather than search over integer monomial sums. No downloaded code or numerical solver is involved. Run from the project root with Python 3.

```powershell
python -B independent/check.py
python -B -c "import json,independent.check as r; assert r.check()==json.load(open('independent/profiles.json'))"
```

Write $F_r$ for the number of ones on layer $r$ of a degree-at-most-six Boolean function on twenty bits with $F_0=0,F_1=20$. Set $a_S=64\widehat f(S)$ using signs $1-2x_i$, and $b_j=\sum_{|S|=j}a_S$, $t=b_0$. These coefficients are integers since multilinear monomial coefficients are integers and each substitution $x_i=(1-\chi_i)/2$ contributes at most one factor of two to the denominator. Parseval gives $64t=\sum a_S^2\ge t^2+\sum_{j>0}|b_j|$.

Let $K_r(j)=[X^r](1-X)^j(1+X)^{20-j}$. Summing each character on a layer gives $64F_r=\sum_j K_r(j)b_j$. Directly comparing the seven coefficients gives the dual identity

$$
-b_1-b_2+b_3+b_4-b_5-b_6
=7t-1456F_0+208F_1-16F_2+208F_{20}-16F_{19}.
$$

Thus $16(190-F_2)+208F_{20}+16(20-F_{19})\le(t-25)(32-t)\le12$ for integral $t$. Consequently all three deficits vanish, and $25\le t\le32$.

The program solves the five equations for $F_0,F_1,F_2,F_{19},F_{20}$ by rational elimination with $t$ and $u=b_1$ free. It tests every integer $|u|\le t(64-t)$ by Parseval and by requiring all $F_r$ to be integers in their allowed intervals. This last step is also immediate by hand. The odd level totals are $(u,-2u,u)$ by the constraints at opposite endpoints and their first layers. It follows that $F_{18}=190-u/2$, so $u$ is nonnegative and even. The signed contribution of these odd levels to the dual is $-4u$ while their absolute sum is $4u$. Thus $8u\le12$ and $u=0$.

The remaining totals are $(b_2,b_4,b_6)=(-3t-40,400+3t,-360-t)$ and $F_3=700+t$. These are necessary profiles, not examples. With $L=(t-25)(32-t)$, the repair estimate leaves at least $440-t-15L/6$ edges, minimized at $t=29$ among the eight possibilities, with value $381$. The script checks the comparison to $380$ arithmetically, taking the external extremal theorem as a separate dependency.

An alternative way to handle odd coefficients in the repair step avoids any support lemma. For $|Q|=4$, keep the extra term $\sum_{T\supset Q, |T|=5}a_T$ on the Fourier side of the monomial identity. It costs at most $5\sum_{|T|=5}|a_T|\le5\sum_{|T|=5}a_T^2$ across quadruples. Since all odd level totals vanish, their full squared energy is included in $L$. The rate $5$ is below the already budgeted $15/2$ per unit of energy. This gives the same contradiction regardless of whether each odd coefficient vanishes individually.
