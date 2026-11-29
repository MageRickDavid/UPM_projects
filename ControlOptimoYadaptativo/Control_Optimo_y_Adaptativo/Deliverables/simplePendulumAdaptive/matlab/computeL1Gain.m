%COMPUTEL1GAIN Offline computation of the L1 adaptation gain g for the
%   inverted pendulum. Prints the line to paste into L1AdaptationLaw.mo.
p.m = 2; p.M = 5; p.l0 = 2; p.b = 1; p.g = 9.81;
p.K = [-10, -15.8194, 252.8571, 64.3126];
T = 0.002;        % adaptation sampling period [s] (must match Ts in Modelica)
Q = eye(4);

[Am, bm, cm] = L1NominalModel(p);
[g, o] = L1PiecewiseConstantGain(Am, cm, T, Q);

fprintf('eig(Am)            = %s\n', mat2str(eig(Am).', 4));
fprintf('|Phi - Phi_VanLoan| = %.2e,  |D*v| = %.2e\n', o.errPhi, o.errDv);
fprintf('g = %s\n', mat2str(g.', 6));
fprintf('\nModelica (L1AdaptationLaw.mo):\n');
fprintf('  parameter Real Ts = %g;\n', T);
fprintf('  parameter Real gain[4] = {%s};\n', strjoin(compose('%.6g', g), ', '));
