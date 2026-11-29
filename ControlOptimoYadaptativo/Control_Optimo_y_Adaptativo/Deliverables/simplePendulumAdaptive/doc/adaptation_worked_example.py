"""Worked example of the piecewise-constant L1 adaptation law (slide 30) for the
inverted pendulum. Prints every intermediate quantity used in L1Controller.pdf, Sec. 2.4."""

import numpy as np, scipy.linalg as sl
from scipy.integrate import quad_vec

np.set_printoptions(precision=4, suppress=False, linewidth=120)
m,M,l0,b,g=2,5,2.0,1,9.81; T=0.002
A0=np.array([[0,1,0,0],[0,-b/M,m*g/M,0],[0,0,0,1],[0,-b/(M*l0),(M+m)*g/(M*l0),0]])
bm=np.array([[0],[1/M],[0],[1/(M*l0)]]); K=np.array([[-10,-15.8194,252.8571,64.3126]]); cm=K.T
Am=A0-bm@K
print('Am=\n',Am); print('eig Am',np.linalg.eigvals(Am))
P=sl.solve_continuous_lyapunov(Am.T,-np.eye(4)); print('P=\n',P, '\ncheck',np.abs(Am.T@P+P@Am+np.eye(4)).max())
w,V=np.linalg.eigh(P); sP=V@np.diag(np.sqrt(w))@V.T; print('eig P',w); print('sqrtP=\n',sP,'\ncheck',np.abs(sP@sP-P).max())
v=np.linalg.solve(sP,cm); print('v=(sqrtP)^-1 cm =',v.ravel())
_,_,VT=np.linalg.svd(v.T); D=VT[1:]; print('D=\n',D,'\nD v =',(D@v).ravel(),' D D^T=I?',np.abs(D@D.T-np.eye(3)).max())
Lam=np.vstack([cm.T,D@sP]); print('Lambda=\n',Lam)
Ab=Lam@Am@np.linalg.inv(Lam); print('Abar=\n',Ab); print('eig Abar',np.linalg.eigvals(Ab))
E=sl.expm(Ab*T); print('e^{Abar T}=\n',E)
Phi1=np.linalg.solve(Ab,E-np.eye(4))@Lam
Phi2=quad_vec(lambda tau: sl.expm(Ab*(T-tau))@Lam,0,T)[0]
Z=np.zeros((8,8)); Z[:4,:4]=Ab; Z[:4,4:]=Lam; Phi3=sl.expm(Z*T)[:4,4:]
print('Phi closed form=\n',Phi1); print('diff quad',np.abs(Phi1-Phi2).max(),' diff vanloan',np.abs(Phi1-Phi3).max())
print('T*Lambda=\n',T*Lam)
print('first col of E:',E[:,0])
yt=0.1; mu=E[:,[0]]*yt; print('mu for ytilde=0.1:',mu.ravel())
sig=-np.linalg.solve(Phi1,mu); print('sigmaHat:',sig.ravel())
gv=-np.linalg.solve(Phi1,E[:,[0]]); print('g:',gv.ravel())
# show that it works: one step of the error dynamics with sigma=0, xtilde along any vector giving ytilde
xt=np.linalg.solve(Lam,np.array([[yt],[0],[0],[0]]))
xt_next=sl.expm(Am*T)@xt+np.linalg.solve(Am,sl.expm(Am*T)-np.eye(4))@sig
print('xtilde(iT) with zeta2=0:',xt.ravel(),' -> xtilde((i+1)T):',xt_next.ravel())
