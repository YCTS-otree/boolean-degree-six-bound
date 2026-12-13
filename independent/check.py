"""Dual certificate and independent exact Walsh-space search. Run with python -B."""
from math import comb
from fractions import Fraction
from itertools import product
import json


def K(r,j):
    return sum((-1)**l * comb(j,l)*comb(20-j,r-l) for l in range(r+1))


def check():
    # Dual by coefficients of the layer-to-spectrum matrix.
    signs = (0,-1,-1,1,1,-1,-1)
    for j in range(7):
        assert 64*signs[j] == (448*int(j == 0) - 1456*K(0,j) + 208*K(1,j)
                               - 16*K(2,j) + 208*K(20,j) - 16*K(19,j))
    levels = {r:[K(r,j) for j in range(7)] for r in range(21)}
    # Enumerate all possibly feasible t, F20, F19 and F2. F0=0, F1=20.
    possible = []
    for t,e,f19,f2 in product(range(65),range(2),range(21),range(191)):
        lower = 7*t+208*20-16*f2+208*e-16*f19
        if lower <= t*(64-t):
            possible.append((t,e,f19,f2))
    assert possible == [(t,0,20,190) for t in range(25,33)]
    # Solve the five endpoint constraints at fixed t and u by rational elimination.
    rows = []
    for t,e,f19,f2 in possible:
        target = {0:0, 1:20, 2:f2, 19:f19, 20:e}
        matrix = [list(map(Fraction,levels[r][2:]+[64*val-t*levels[r][0],-levels[r][1]]))
                  for r,val in target.items()]
        for j in range(5):
            pivot = next(k for k in range(j,5) if matrix[k][j])
            matrix[j],matrix[pivot] = matrix[pivot],matrix[j]
            matrix[j] = [s/matrix[j][j] for s in matrix[j]]
            for k in range(5):
                if k != j:
                    matrix[k] = [s-matrix[k][j]*v for s,v in zip(matrix[k],matrix[j])]
        assert all(c.denominator == 1 for row in matrix for c in row)
        params = [(int(row[-2]),int(row[-1])) for row in matrix]
        budget = t*(64-t)
        for u in range(-budget,budget+1):
            b = [t,u]+[c+a*u for c,a in params]
            if sum(map(abs,b[1:])) > budget:
                continue
            F = [sum(c*a for c,a in zip(levels[r],b)) for r in range(21)]
            if any(v % 64 or v < 0 or v > 64*comb(20,r) for r,v in enumerate(F)):
                continue
            F = [v//64 for v in F]
            assert b == [t,0,-3*t-40,0,400+3*t,0,-360-t]
            assert F[3] == 700+t
            slack = budget-sum(map(abs,b[1:]))
            assert slack == (t-25)*(32-t) and 4*slack*32 < 64**2
            repaired = comb(20,3)-F[3]-15*slack//6
            assert repaired > (20**3-20)//21
            rows.append(dict(walsh=b,layers=F,slack=slack,repaired_at_least=repaired))
    assert len(rows) == 8
    return rows


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without optimization to retain assertions.")
    print(json.dumps(check(),indent=1))
