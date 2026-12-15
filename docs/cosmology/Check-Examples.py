"""Part IX. Run with Python 3.10+ and its standard library.
This checks selected arithmetic and conditional examples from all twelve articles.
It does not fit a full cosmology or establish that the assumed transfer law is physical.
References and assumptions are in the corresponding numbered HTML pages.
"""
from math import exp, expm1, log, sqrt, fsum, pi, factorial, isclose
from random import Random

def check(x,target,tol=1.e-10):
    if not isclose(x,target,rel_tol=0.,abs_tol=tol):
        raise ValueError((x,target,tol))
def require(truth):
    if not truth: raise ValueError("failed condition")
def eps(n):return 13.6/(n*n)
def S(x):return sqrt(max(0.,1.-x*x))
def tip(e,n):return S(eps(n)/e)
def direct(e,n):return tip(e,n)/sqrt(2)

# Distances in units of H or cH. This is the intersection of energy and causal bounds.
def radius(depth,L):
    if not 0 <= L <= depth:
        return None
    return min(L,sqrt(depth**2-L**2))
def direct_lookback(g):
    return sqrt((1-g**-2)/2)

# Particle input E and receiver shortfall epsilon give eta. The measured
# receiving energy gives a second ratio s. A hard energy test compares them.
def required(epsilon,E):
    if epsilon<0 or E<=0: raise ValueError((epsilon,E))
    return epsilon/E
def accepted(epsilon,E,received):
    return received/E >= required(epsilon,E)
def doppler_share(beta):
    return sqrt((1-beta)/(1+beta))

# 77. Rounded isolated-atom thresholds and population lifetime.
check(10.2/eps(2),3)
require(tip(10.2,2)<sqrt(2)*direct_lookback(4)<tip(10.2,3))
check(direct_lookback(4)*sqrt(2),.96825,5e-6)
check(10.2/eps(3),6.75)
require(eps(3)<10.2/4<eps(2))
check(exp(-9/5.27),.181,.001)
check(required(eps(2),10.2),1/3)
check(required(eps(3),10.2),4/27)
for n in (2,3):
    U=13.6-eps(n)
    E=U
    check(U/E,1)
    check(required(eps(n),E),1/3 if n==2 else 1/8)
    require(accepted(eps(n),E,E/4)==(n==3))
print("77   Thresholds in eV",eps(2),eps(3))

# 78. Compare distances in Mpc. Speed of light in km/s.
# One emission event, same direct flight and receiver, different velocities.
for beta,yes in [(0.,True),(.6,False)]:
    require(accepted(3.4,5.1,5.1*doppler_share(beta))==yes)
c=299792.458
r=112.2
Q=1-(1+8525.7/c)**-2
cH=r*sqrt(2/Q)
cT=2*r/Q
cz1=c*((1-2*(51.5/cH)**2)**-.5-1)
cz2=c*((1-2*51.5/cT)**-.5-1)
check(cz1,1737,1)
check(cz2,3824,1)
# One-sided initial slope in units of the adopted length scale.
step=1e-6
check(((1-2*step**2)**-.5-1)/step,0,2e-6)
check(((1-2*step)**-.5-1)/step,1,2e-6)
g=7.34
x=sqrt((1-g**-2)/2)
Hyr=cH*3.085677581491367e19/(c*31557600)
drift=2000*c*x**3*g*g/Hyr
check(drift,5.01,.01)
print("78   Two predictions for UGC 3789, km/s",cz1,cz2,"Drift at z=6.34, m/s/yr",drift)

# 79. Three available windows and a finite-exposure energy.
windows=[(.1,.2),(.4,.5),(.60,.69)]
def clipped(lim):return max(min(lim,b) for a,b in windows if a<=lim)
check(clipped(direct(10.2,2)),2/3)
check(clipped(direct(10.2,3)),.69)
require(S(.69*sqrt(2))>required(eps(3),10.2))
check(S(.69*sqrt(2)),.219,.0005)
E95=-10.2*log(1-.05**.01)
check(E95,35.93,.01)
check(direct(E95,2),.70393,6e-6)
check(direct(E95,3),.70648,6e-6)
print("79   95% cut in eV and lookbacks",E95,direct(E95,2),direct(E95,3))

# 80. Two histories with the same energy sum and different signed readouts.
for j in (2,3):
    q=2.55*2**-j
    check(5.1+q+(2.55-q),7.65)
    require((abs(q)>=.50)==(j==2))
print("80   Last half-life count with readable contrast",log(2.55/.50)/log(2))

# For the counterexample let one minute elapse in flight then two in storage.
scale=sqrt(32/15)
check(10.2*S(sqrt(2)/scale),2.55)
for j in (2,3):
    remaining=2.55*(.5**j)
    require(accepted(.50,2.55,remaining)==accepted(.50,10.2,remaining))
check(.5/2.55,.1961,.00005)
check(.5/10.2,.0490,.00005)
check(10.2*S(sqrt(10)/scale),0)
check(2.55*.5**2,.6375)

# 81. Scan an ideal threshold at a known distance. Test proportional energies.
lo,hi=required(3.9,10),required(4.1,10)
require(lo<=8/20<hi)
require(7/20<lo)
check(6.25*S(.6),5)
check(S(4*sqrt(2)/6.25),.4252,.00005)
for j in range(1001):
    d=j/1000
    s=S(d)
    for E in (5.1,10,10.2,20,20.4):
        edge=E*s
        check(required(edge,E),s)
        require(accepted(edge,E,edge))
        require(not accepted(edge+1e-6,E,edge))
        check(required(2*edge,2*E),s)
        require(accepted(3.4,E,edge)==accepted(6.8,2*E,2*edge))
print("81   Threshold scans and proportional-energy checks passed.")
# 81. Three events in years and light-years. All share the same positive 4D distance.
for flight,storage in [(3,1),(5/sqrt(2),0),(0,5)]:
    r=flight
    lookback=flight+storage
    check(r**2+lookback**2,25)
    check(sqrt(25-lookback**2),r)
check(sqrt(1-.8**2),.6)
check(5/sqrt(2),3.54,.005)
print("81   Verified the 3-4-5 slice, direct ray and time-only tip.")

# 81–82. Compare the two distance calculations over the whole domain.
total=0
for E in [5.1,10.2,20.4,40.8]:
    for n in (2,3):
        h=tip(E,n)
        check(E*S(h),eps(n),2.e-12)
        for j in range(1001):
            L=j/1000
            require((E*S(L)>=eps(n)) == (L<=h))
            require((E*S(L*sqrt(2))>=eps(n)) == (L<=h/sqrt(2)))
            if L<h:
                R=sqrt(h*h-L*L)
                check(S(sqrt(L*L+R*R))*E,eps(n),1.e-12)
                require((L/R>1)==(L>h/sqrt(2)))
            total+=1
print("81   Channel/date combinations checked",total)
check(1-1/sqrt(2),.292893,1e-6)
for depth in (1.,tip(10.2,2),tip(10.2,3)):
    check(radius(depth,depth/sqrt(2)),depth/sqrt(2))
    for j in range(1001):
        look=j*depth/1000
        require(radius(depth,look)<=depth/sqrt(2)+1e-12)
check(direct_lookback(2),.6124,.00005)
print("82   Fraction of reconstructed slice range faster than light",1-1/sqrt(2))

check(sqrt(1-(102/125)**2),.57805,.000005)
# 83. A non-monotone example prevents a single lower energy cutoff.
require([accepted(3.4,E,E*s) for E,s in zip((5.1,10.2,20.4),(1.,.25,1.))]==[True,False,True])
# 83. Moments of the truncated Planck photon distribution.
def F(m,y):
    # Tail expansion for y >= 1.7 in these examples.
    return fsum(exp(-j*y)*factorial(m)*fsum(y**k/(factorial(k)*j**(m+1-k))
        for k in range(m+1)) for j in range(1,100))
def mean(a,theta):return theta*F(3,a/theta)/F(2,a/theta)
def probability(theta):return F(2,9/theta)/F(2,6.8/theta)
def inverse(f,v):
    lo,hi=.1,2.
    for j in range(60):
        t=(lo+hi)/2
        if f(t)<v:lo=t
        else:hi=t
    return (lo+hi)/2
for a,expected in [(3.4,4.919048),(6.8,8.084262)]:
    check(mean(a,1),expected,1e-6)
    check(inverse(lambda t:mean(a,t),expected),1.,1e-6)
    print("83   Cut, mean in eV, hot-source share",a,mean(a,1),F(2,a/2)/(F(2,a)+F(2,a/2)))
rng=Random(83)
p=probability(1)
hits=sum(rng.random()<p for _ in range(10000))
check(hits,1779)
T=inverse(probability,hits/10000)*11604.51812
check(T,11514,1)
print("83   Two-bin estimate in kelvin",T)
E=[5.1]*10+[10.2,20.4]
for n in [2,3]:
    last=0
    for j in range(1000):
        V=[max(0,tip(e,n)**2-(j/1000)**2)**1.5 for e in E]
        if not sum(V):break
        mu=fsum(e*w for e,w in zip(E,V))/sum(V)
        require(mu>=last-1e-10)
        last=mu
    # Traces populate only the causally accessible volume.
    last=0
    for j in range(1,1000):
        V=[(radius(tip(e,n),j/1000) or 0.)**3 for e in E]
        if not sum(V):break
        mu=fsum(e*w for e,w in zip(E,V))/sum(V)
        require(mu>=last-1e-10)
        last=mu
# 84. A fixed energy inventory and the farthest beacon.
for g,expected in [(1,6.8),(2,15.3)]:
    kept=[e for e in E if e/g>=eps(2)]
    missed=[e for e in E if e/g<eps(2)]
    check(fsum(kept+missed),81.6)
    check(fsum(kept)/len(kept),expected)
require(direct(5.1,2)>.5>direct(4.8,2))
require(required(3.4,5.1)<1/sqrt(2)<required(3.4,4.8))
check(sqrt(tip(5.1,2)**2-.5**2)-.5,.05277,.000005)
print("84   Limiting energy in eV",eps(2)/S(.5*sqrt(2)))

# 85. NASA LAMBDA COBE/FIRAS table columns 1, 3 and 4 (see Article 85).
k=[2.27,2.72,3.18,3.63,4.08,4.54,4.99,5.45,5.9,6.35,6.81,7.26,7.71,8.17,8.62,9.08,9.53,9.98,10.44,10.89,11.34,11.8,12.25,12.71,13.16,13.61,14.07,14.52,14.97,15.43,15.88,16.34,16.79,17.24,17.7,18.15,18.61,19.06,19.51,19.97,20.42,20.87,21.33]
resid=[5,9,15,4,19,-30,-30,-10,32,4,-2,13,-22,8,8,-21,9,12,11,-29,-46,58,6,-6,6,-17,6,26,-12,-19,8,7,14,-33,6,26,-26,-6,8,26,57,-116,-432]
sigma=[14,19,25,23,22,21,18,18,16,14,13,12,11,10,11,12,14,16,18,22,22,23,23,23,22,21,20,19,19,19,21,23,26,28,30,32,33,35,41,55,88,155,282]
C=299792458.
hp,kb=6.62607015e-34,1.380649e-23
def B(nu,T):return 2*hp*nu**3/C**2/expm1(hp*nu/(kb*T))
def peak(T):return B(2.82143937*kb*T/hp,T)
def rms(v):return sqrt(fsum((a/b)**2 for a,b in zip(v,sigma))/fsum(1/b**2 for b in sigma))
check(rms(resid)*1e-23/peak(2.725)*1e6,49.25,.02)
for j,expected in [(.005,32.9),(.01,131.4),(.02,524.8)]:
    M=[(B(x*C*100,2.725*(1-j))+B(x*C*100,2.725*(1+j)))/2 for x in k]
    def err(t):return rms([m-B(x*C*100,t) for m,x in zip(M,k)])
    lo,hi=2.70,2.80
    for i in range(80):
        x,y=(2*lo+hi)/3,(lo+2*hi)/3
        if err(x)>err(y):lo=x
        else:hi=y
    t=(hi+lo)/2
    ppm=err(t)/peak(t)*1e6
    check(ppm,expected,.08)
    print("85   Split, fitted temperature, ppm",j,t,ppm)
g,nu=7.338,556.936e9
line_meV=hp*nu/1.602176634e-22
check(line_meV/g,.3139,.00005)
check(1/g,.1363,.00005)
check(.30/line_meV,.1302,.00005)
check(.32/line_meV,.1389,.00005)
check(direct_lookback(g),.70051,.000005)
require(direct_lookback(line_meV/.32)<direct_lookback(g)<direct_lookback(line_meV/.30))
x=hp*nu/(kb*2.72548)
occupation=log((1-exp(-x*g))/(1-exp(-x/g)))/((g-1/g)*x)
check(hp*nu/kb/log(1+1/occupation),4.9,.012)
depth=396+6.08e-12*(B(nu,20)-B(nu,17.4))/g**3*1e32
check(depth,718,2)
print("85   Conditional central water dip in microjansky",depth)

# 86. One-zone pp-I comparison. The coefficients in the article are rounded.
mp,md,m3=1.672621924e-27,3.343583776e-27,5.00641278e-27
def coeff(m,z,S0):
    th=kb*15.6e6
    N=40000
    dx=100/N
    q=pi/137.035999084*z*sqrt(2*m*C*C/th)
    integral=dx*fsum(exp(-x-q/sqrt(x)) for x in ((i+.5)*dx for i in range(N)))
    return S0*1.602176634e-13*1e-28*sqrt(8/(pi*m*th))*integral*1e6
K11=coeff(mp/2,1,4.09e-25)
K12=coeff(mp*md/(mp+md),1,2.03e-7)
K33=coeff(m3/2,4,5.21)
for a,b in [(K11,1.47e-43),(K12,1.695e-26),(K33,6.982e-34)]:
    require(abs(a/b-1)<.002)
tau=1/(K11*150/1.6605390666e-24)/(31557600*1e9)
Y=4.57/(4.57+tau)
f=.2458/Y
D=K11/(2*K12)*f*(1-Y)/(1-f*Y)
check(Y,.657,.001)
for j in range(101):
    mix=j/100
    ratio=K11/(2*K12)*mix*(1-Y)/(1-mix*Y)
    require(0 <= ratio <= K11/(2*K12)*(1+1e-14))
check(D,7.38e-19,1.e-21)
print("86   Processed fraction, mixture D/H",f,D)

# 87. DESI DR1 Table 1 central values. First-order covariance propagation.
for z,X,Y,sX,sY,rho in [(.510,13.62,20.98,.25,.61,-.445),(.930,21.71,17.88,.28,.35,-.389)]:
    g=1+z
    F=X/Y
    err=F*sqrt((sX/X)**2+(sY/Y)**2-2*rho*sX*sY/(X*Y))
    require(g**3-g>g*g-1>F)
    dist=sqrt(2)*direct_lookback(g)
    slope=-dist*(S(dist+step)-S(dist-step))/(2*step*S(dist))
    check(slope,g*g-1,1e-8)
    if z==.510:
        check(F,.649,.0005)
        check(F/g,.430,.0005)
        check(slope,1.2801,1.e-8)
        check(slope*g,1.932951,1.e-8)
    print("87   z, DESI fitted ratio and propagated error, frozen and moving trials",z,F,err,g**3-g,g*g-1)

# 88. The pairs have equal eta and hence equal eligibility under common s.
for L,decision in [(.60,True),(.68,False)]:
    s=S(sqrt(2)*L)
    for eps_pair,energy_pair in [(3.4,10.2),(6.8,20.4)]:
        check(required(eps_pair,energy_pair),1/3)
        require(accepted(eps_pair,energy_pair,energy_pair*s)==decision)
check(20.4*S(.60*sqrt(2)),10.795,.0005)
# 88. A direct ray and a delayed record at equal positive distance.
check(10.2*S(.68),7.479,.0005)
check(10.2*S(sqrt(.6**2+.6**2)),10.2*S(.6*sqrt(2)))
check(10.2*S(.6*sqrt(2)),5.397,.0005)
# Fresh observations versus retained logs.
for n,expected in [(2,[906,941]),(3,[902,906])]:
    dates=[]
    for T in (1000,1001):
        allowed=[T-L for L in (50,60,68) if S(sqrt(2)*L/100)*10.2>=eps(n)]
        allowed.extend(t for t in (902,906) if S((T-t)/100)*10.2>=eps(n))
        dates.append(min(allowed))
    require(dates==expected)
    print("88   Level, fresh dates, oldest retained",n,dates,min(dates))
# Observation audit. All comparisons below specify which list is being counted.
lamp = [1]*10 + [2, 4]
for threshold, expected_count, expected_mean in [(1,12,4/3),(2,2,3),(4,1,4)]:
    kept = [e for e in lamp if e >= threshold]
    unseen = [e for e in lamp + [0.5] if e >= threshold]
    require(kept == unseen and len(kept) == expected_count)
    check(sum(kept)/len(kept), expected_mean)
    require(sum(kept)+sum(e for e in lamp if e<threshold)==sum(lamp))
# Same pulse interval after twofold stretching or missing alternate pulses.
require([2*i for i in range(4)] == list(range(8))[::2])
# Independent exposures, known opportunities, no false counts.
check((1-.01)**100, 0.3660323412732292)
check((1-.1)**100, 0.00002656139888758754)
# Equal populations can give an unequal detected split.
check((.8*50)/(.8*50+.2*50), .8)
# Settings paired with outcomes distinguish two otherwise identical sets.
require(set((0,1)) == set((1,0)) and (0,1) != (1,0))
# A revised distance calibration can fit identical direct rays for every time weight.
for alpha in (0.05, 0.5, 1, 3, 20):
    for L in (0.1, 1, 3):
        u = sqrt(L**2 + alpha*L**2)
        check(exp(-u/sqrt(1+alpha)),exp(-L))
print("Observation audit   hidden flash, selection, clock, nulls and direct rays passed")
# Inherited comparisons. These checks establish cancellations, not a sky fit.
line_g = 1 + 6.3369
check(1/line_g,0.13630,0.00001)
for duration in (10, 20, 200):
    L = duration*sqrt((1-line_g**-2)/2)
    check(sqrt(1-2*(L/duration)**2),1/line_g)
# A changed common length cannot reconcile the two prescriptions.
for rd in (1,100,150):
    check((13.62*rd)/(20.98*rd),13.62/20.98)
check(818/396,2.066,0.001)
check(10**(-4.622)*1e6,23.88,0.01)
require(10**(-4.622)/4.33e-18 > 5e12)
print("Inherited comparisons   stretch, free time scale, common ruler, line contrast, D/H passed")
# Pages on assumptions. One observation date, one receiver and three lines.
def joint_sample(x, mode='trace'):
    energies = [5.1, 10.2, 20.4]
    source = [10, 1, 1]
    b = [sqrt(max(0.,1-(3.4/e)**2-x*x)) for e in energies]
    if mode=='source_line':
        source = [0,0,1]
    if mode=='direct':
        weights = [ni if bi >= x else 0 for ni,bi in zip(source,b)]
    else:
        weights = [ni*min(x,bi)**3 for ni,bi in zip(source,b)]
    total = sum(weights)
    mu = sum(e*w for e,w in zip(energies,weights))/total if total else None
    return b[-1],mu
r1,e1 = joint_sample(.95)
r2,e2 = joint_sample(.70)
check((r2-r1)/.25,1.7214902529496308)
check(e2,13.591821053173046)
check(100*(1-e2/e1),33.37342620993604)
check(100*(1-e2/joint_sample(.75)[1]),15.899642709005256)
check(joint_sample(.65,'direct')[1],15.3)
check(1-1/sqrt(2),.29289321881345254)
prev = float('inf')
for tick in range(15,501):
    x = 1-tick/1000
    r,mu = joint_sample(x)
    require(mu<=prev+1e-10)
    prev = mu
    check(joint_sample(x,'source_line')[1],20.4)
    require((x>sqrt(35/72)) == (x/r>1))
    require((x>sqrt(35/72)) == (joint_sample(x,'direct')[1] is None))
    if x>sqrt(8/9):check(mu,20.4)
# At most one distinct edge within tolerance. First events can still tie.
edges=[3*i for i in range(1000)]
for start in (0,1,33,2000,3000):
    require(sum(abs(b-start)<=1 for b in edges)<=1)
require(all(max(b,3000)==3000 for b in edges))
# First-order coefficient in the finite smooth-spectrum limiting case.
check(2*(6**2-1)/7,10.)
print("Joint example   speed, selection, trace deletion, discrete plateau, 486 slices and alignment passed")
print("All example checks passed.")
