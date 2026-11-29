"""Worked example of the L1 control law (compensation sigma_m and low-pass filter C(s))
for the inverted pendulum. Prints every intermediate quantity used in L1Controller.pdf, Sec. 2.5."""
import numpy as np, scipy.linalg as sl, scipy.signal as ss
np.set_printoptions(precision=4, suppress=True, linewidth=120)
m,M,l0,b,g=2,5,2.0,1,9.81; T=0.002; wc=40.0; lam=10.0
A0=np.array([[0,1,0,0],[0,-b/M,m*g/M,0],[0,0,0,1],[0,-b/(M*l0),(M+m)*g/(M*l0),0]])
bm=np.array([[0],[1/M],[0],[1/(M*l0)]]); K=np.array([[-10,-15.8194,252.8571,64.3126]]); cm=K.T
Am=A0-bm@K
# --- transfer functions cm'(sI-Am)^-1 (row of 4) and M(s)
den=np.poly(Am); print('det(sI-Am) =',den)
NM=ss.ss2tf(Am,bm,cm.T,0)[0][0]; print('num M(s) =',NM, ' zeros',np.roots(np.trim_zeros(NM,'f')))
Ni=[]
for i in range(4):
    ei=np.zeros((4,1)); ei[i]=1
    n=ss.ss2tf(Am,ei,cm.T,0)[0][0]; Ni.append(n); print(f'num H_{i+1}(s) =',n)
# --- compensation realization
cb=(cm.T@bm).item(); cA=(cm.T@Am); print('cm^T bm =',cb); print('cm^T Am =',cA)
Ae=Am-bm@(cA+lam*cm.T)/cb; Be=bm@cm.T/cb-np.eye(4)
print('Ae=\n',Ae); print('eig Ae',np.linalg.eigvals(Ae)); print('Be=\n',Be)
Ce=-(cA+lam*cm.T)/cb; De=cm.T/cb; print('Ce =',Ce,' De =',De)
print('Be bm =',(Be@bm).ravel(),'  De bm =',(De@bm).item())
# DC gain of sigma_m wrt sigma
Gdc=Ce@np.linalg.solve(-Ae,Be)+De; print('DC gain sigma_m/sigma =',Gdc)
Gdc2=(cm.T@np.linalg.solve(Am,np.eye(4)))/(cm.T@np.linalg.solve(Am,bm)).item(); print('check cm^T Am^-1 /cm^T Am^-1 bm =',Gdc2)
# --- example with sigma from the adaptation example (ytilde = 0.1)
gv=np.array([-1.459,-12.933,-2.539,-1.190])
sig=gv*0.1; print('sigmaHat =',sig)
print('sigma_m(0+) with e=0 :',(De@sig).item())
print('sigma_m steady state  :',(Gdc@sig).item())
# time response for sigma held constant
t=np.linspace(0,1.0,5001)
sysE=ss.StateSpace(Ae,Be,Ce,De); _,sigma_m,xe=ss.lsim(sysE,np.tile(sig,(len(t),1)),t)
for tt in [0,0.002,0.01,0.05,0.1,0.3,1.0]:
    k=np.argmin(abs(t-tt)); print(f't={tt:5.3f} sigma_m={sigma_m[k]: .4f}  cm^T e={(cm.T@xe[k]).item(): .2e}')
# --- low-pass filter
_,u,_=ss.lsim(ss.lti([wc],[1,wc]),-sigma_m,t)
for tt in [0,0.002,0.025,0.05,0.1,0.3,1.0]:
    k=np.argmin(abs(t-tt)); print(f't={tt:5.3f} u={u[k]: .4f}')
a=np.exp(-wc*T); print('one-sample ZOH update: u+ = %.5f u + %.5f (r-sigma_m)'%(a,1-a))
w=2*np.pi; Cj=wc/(1j*w+wc); print('|C(j2pi)|=%.4f phase=%.2f deg'%(abs(Cj),np.angle(Cj,deg=True)))
for wn in [1/T*np.pi]: print('|C| at Nyquist %.1f rad/s: %.4f'%(wn,abs(wc/(1j*wn+wc))))
# C(s)/M(s) properness
num=wc*den; dn=np.polymul([1,wc],np.trim_zeros(NM,'f')); print('C/M num',num,' den',dn)
