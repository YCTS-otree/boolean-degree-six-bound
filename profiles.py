"""Exact layer enumeration. No solver or LP assumptions. Degree 4 through 6."""
from math import comb
from itertools import product
from functools import lru_cache
import sys

def psi(t,m):
    q,r = divmod(t,m)
    return q*q*m+(2*q+1)*r

def walsh(a,d):
    return tuple((-1)**j * sum(comb(i,j)*a[i]*2**(d-i) for i in range(j,d+1)) for j in range(d+1))

def budget(n,d,a):
    b=walsh(a,d)
    return 2**d*b[0]-sum(psi(t,comb(n,j)) for j,t in enumerate(b))

def profiles(n,d):
    # fixed parameters Fn, F2, F(n-1), followed by A3 and A4.
    # Derive affine forms for every layer count from the remaining free parameters.
    m=d-1
    def coeff(xs):
        fn,f2,prev,*z=xs
        a=[0,n,f2-n*(n-1)]+z
        x=fn-sum(a)
        y=prev-sum((n-i)*v for i,v in enumerate(a))
        a.append(y-(n-d)*x)
        a.append(x-a[-1])
        return a
    def vec(a):return [sum(comb(n-j,k-j)*a[j] for j in range(min(d,k)+1)) for k in range(n+1)]
    base=vec(coeff([0]*m))
    unit=[vec(coeff([int(i==j) for i in range(m)])) for j in range(m)]
    forms=[[v]+[b[i]-v for b in unit] for i,v in enumerate(base)]
    for x0,x1,x2 in product(range(2),range(comb(n,2)+1),range(n+1)):
        fixed=[x0,x1,x2]
        bounds=[]
        for i,(b,c0,c1,c2,*other) in enumerate(forms):
            x=b+c0*x0+c1*x1+c2*x2
            if not any(other) and not 0<=x<=comb(n,i):break
            bounds.append((x,comb(n,i),*other))
        else:
            if m==3:yield coeff(fixed);continue
            size=8*comb(n,3)  # each cubic Möbius coefficient has at most eight summands
            lo,hi=-size,size
            lows=[]; highs=[]
            for b,B,c,*rest in bounds:
                e=rest[0] if rest else 0
                for v,w,y in [(c,e,B-b),(-c,-e,b)]:
                    if w>0:highs.append((v,w,y))
                    elif w<0:lows.append((v,w,y))
                    elif v>0:hi=min(hi,y//v)
                    elif v<0:lo=max(lo,-((-y)//v))
            for a,b,c in lows:
                for r,s,t in highs:
                    v=a*s-b*r
                    y=c*s-b*t
                    if v>0:hi=min(hi,y//v)
                    elif v<0:lo=max(lo,-((-y)//v))
                    elif y<0: hi=lo-1
            for z in range(lo,hi+1):
                if m==4:yield coeff(fixed+[z]);continue
                low=max(-((v*z-y)//w) for v,w,y in lows)
                high=min((y-v*z)//w for v,w,y in highs)
                for u in range(low,high+1):
                    yield coeff(fixed+[z,u])

if __name__=='__main__':
 for st in sys.argv[1:] or ['10,4','15,5','14,5','20,6']:
    n,d=map(int,st.split(','))
    tot=good=0
    best=-10**9
    from collections import Counter
    dist=Counter()
    for a in profiles(n,d):
        tot+=1
        b=budget(n,d,a)
        best=max(best,b)
        if b>=0:
            good+=1
            dist[b]+=1
            if good<4:print(a,walsh(a,d),b)
    print(n,d,'total',tot,'passed',good,'max slack',best,'distribution',sorted(dist.items())[:30],flush=True)
