%COMPUTEDP_L1 Offline design of the L1 controller for the double pendulum.
%   Prints every constant used by the Modelica package DoublePendulumAdaptive.
%   1) LQR  2) reference model (Am, bm, cm = K')  3) M(s), checks C1, C2
%   4) adaptation gain g  5) sigmaM transfer functions N_k/N_M  6) C(s)
%   7) frozen-parameter check of the LQR loop for m2 in [0.2, 0.3]
p.mc = 2; p.m1 = 0.2; p.m2 = 0.2; p.l1 = 0.6; p.l2 = 0.6; p.b = 0.1; p.g = 9.81;
Q  = diag([10 10 100 10 100 10]);  R = 1;    % LQR weights
T  = 0.002;                                  % adaptation period [s]
wc = 40;                                     % L1 filter bandwidth [rad/s]
m2End = 0.3;                                 % final tip mass [kg]

% 1) LQR on the nominal model,  F_LQR = -K*x
[A0, bm] = DP_NominalModel(p);
K  = lqr(A0, bm, Q, R);
Am = A0 - bm*K;
cm = K.';
Am(abs(Am) < 1e-12) = 0;  bm(abs(bm) < 1e-12) = 0;   % round-off of exact zeros
fprintf('K = %s\n', mat2str(K, 6));
fprintf('eig(Am) = %s\n', mat2str(eig(Am).', 4));

% 2-3) M(s) and the conditions on cm = K'
[M, H, info] = L1OutputTF(Am, bm, cm);
fprintf('cm''*bm = %.4f (C1: %d)   zeros of M = %s (C2: %d)   M(0) = %.4f\n', ...
        info.cmbm, info.C1, mat2str(info.zeros.', 4), info.C2, info.M0);

% 4) adaptation gain
[g, o] = L1PiecewiseConstantGain(Am, cm, T, eye(6));
fprintf('g = %s   (|Phi-PhiVL| = %.1e)\n', mat2str(g.', 6), o.errPhi);

% 5) sigmaM(s) = sum_k N_k/N_M sigmaHat_k
n = 6;  N = zeros(n, n);
for k = 1:n
    [num, den] = tfdata(H(k), 'v');
    N(k, :) = num(2:end);
end
N(abs(N) < 1e-9*max(abs(N(:)))) = 0;
NM = info.numM;
fprintf('check sum_k bm_k*N_k - NM = %.1e\n', max(abs(bm.'*N - NM)));

% 6) C(s)
[C, ic] = L1LowPassFilter(wc, M, T, 2*pi*0.5);
fprintf('C/M proper: %d,  wc / fastest pole of Am = %.1f\n', ic.proper, wc/ic.wAm);

% 7) frozen LQR loop for the varying tip mass
for m2 = linspace(p.m2, m2End, 5)
    q = p;  q.m2 = m2;  [Aq, bq] = DP_NominalModel(q);
    fprintf('m2 = %.3f  max Re eig(A - b K) = %.3f\n', m2, max(real(eig(Aq - bq*K))));
end

% ---- Modelica constants ----
f  = @(v) strjoin(compose('%.10g', v), ', ');
fm = @(A) ['[', strjoin(arrayfun(@(i) f(A(i, :)), 1:size(A, 1), 'UniformOutput', false), '; '), ']'];
fprintf('\n// LQRControllerDoublePendulum.mo, yReal.mo, statePredictor.mo:  K = cm''\n');
fprintf('parameter Real K[6] = {%s};\n', f(K));
fprintf('// statePredictor.mo\n');
fprintf('parameter Real Am[6, 6] = %s;\n', fm(Am));
fprintf('parameter Real bm[6] = {%s};\n', f(bm));
fprintf('// L1AdaptationLaw.mo\n');
fprintf('parameter Real gain[6] = {%s};\n', f(g));
fprintf('// simulation.mo\n');
fprintf('parameter Real NM[6] = {%s};\n', f(NM));
for k = 1:n, fprintf('H%d: b = {%s}\n', k, f(N(k, :))); end
fprintf('C: b = {%g}, a = {1, %g}\n', wc, wc);
