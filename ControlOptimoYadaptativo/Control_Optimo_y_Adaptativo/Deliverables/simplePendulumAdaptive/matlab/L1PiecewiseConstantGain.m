function [g, out] = L1PiecewiseConstantGain(Am, cm, T, Q)
%L1PIECEWISECONSTANTGAIN Adaptation gain of the piecewise-constant L1 law.
%   sigmaHat(iT) = -Phi(T)^-1 * mu(iT) = g * yTilde(iT)
%   with
%     A_m' P + P A_m = -Q
%     Lambda = [cm'; D*sqrtm(P)],  D*(cm'*inv(sqrtm(P)))' = 0,  D*D' = I
%     Abar   = Lambda*Am/Lambda
%     Phi(T) = int_0^T expm(Abar*(T-tau))*Lambda dtau = Abar\(expm(Abar*T)-I)*Lambda
%     mu(iT) = expm(Abar*T)*e1*yTilde(iT)
%   so g = -Phi(T)\(first column of expm(Abar*T)).
%
%   out returns every intermediate quantity (P, sqrtP, v, D, Lambda, Abar,
%   eAT, Phi, Phi_vanLoan) for checking.
if nargin < 4 || isempty(Q), Q = eye(size(Am, 1)); end
n  = size(Am, 1);
cm = cm(:);

% Step 1: Lyapunov equation  Am'*P + P*Am = -Q   (lyap(A,Q): A*X + X*A' + Q = 0)
P = lyap(Am.', Q);
P = (P + P.')/2;
assert(all(eig(P) > 0), 'P is not positive definite');

% Step 2: symmetric square root
[V, L] = eig(P);
sqrtP  = V*diag(sqrt(diag(L)))*V.';

% Step 3: D = orthonormal basis of the complement of v = sqrtP^-1 * cm
v = sqrtP \ cm;
D = null(v.').';                 % (n-1) x n, D*v = 0, D*D' = I

% Step 4: Lambda
Lambda = [cm.'; D*sqrtP];

% Step 5: Abar and its exponential
Abar = Lambda*Am/Lambda;
eAT  = expm(Abar*T);

% Step 6: Phi(T) (closed form) and check with Van Loan block exponential
Phi = Abar \ (eAT - eye(n)) * Lambda;
E   = expm([Abar, Lambda; zeros(n, 2*n)]*T);
PhiVL = E(1:n, n+1:2*n);

% Steps 7-8 collapsed into a constant gain
g = -Phi \ eAT(:, 1);

out = struct('P', P, 'sqrtP', sqrtP, 'v', v, 'D', D, 'Lambda', Lambda, ...
             'Abar', Abar, 'eAT', eAT, 'Phi', Phi, 'PhiVanLoan', PhiVL, ...
             'errPhi', norm(Phi - PhiVL, inf), 'errDv', norm(D*v, inf));
end
