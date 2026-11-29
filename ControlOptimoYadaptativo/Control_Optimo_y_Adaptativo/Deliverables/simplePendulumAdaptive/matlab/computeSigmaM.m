%COMPUTESIGMAM Transfer functions of the L1 control law in the s domain.
%   sigmaM(s) = sum_k N_k(s)/N_M(s) * sigmaHat_k(s)
%   u(s)      = C(s)*(r(s) - sigmaM(s)),   C(s) = wc/(s + wc)
%   where cm'*(sI-Am)^-1 = [N_1 ... N_4]/Delta  and  M(s) = N_M/Delta.
%   Prints the coefficient vectors (highest power of s first) for
%   Modelica.Blocks.Continuous.TransferFunction.
p.m = 2; p.M = 5; p.l0 = 2; p.b = 1; p.g = 9.81;
p.K = [-10, -15.8194, 252.8571, 64.3126];
wc = 40;

[Am, bm, cm] = L1NominalModel(p);
[M, H, info] = L1OutputTF(Am, bm, cm);
n = size(Am, 1);

N = zeros(n, n);                       % row k = numerator of H_k (degree 3)
for k = 1:n
    [num, den] = tfdata(H(k), 'v');
    assert(max(abs(den - info.den)) < 1e-9, 'H_k does not share det(sI-Am)');
    N(k, :) = num(2:end);              % leading coefficient (s^4) is zero
end
NM = info.numM;
N(abs(N) < 1e-9*max(abs(N(:)))) = 0;   % round-off of exact zeros (e.g. N3(0))

fprintf('Delta(s) = %s\n', poly2str(info.den, 's'));
for k = 1:n, fprintf('N%d(s) = %s\n', k, poly2str(N(k, :), 's')); end
fprintf('NM(s) = %s\n', poly2str(NM, 's'));
fprintf('check sum_k bm_k*N_k - NM = %.2e\n', max(abs(bm.'*N - NM)));
fprintf('roots of NM (poles of sigmaM) = %s\n', mat2str(roots(NM).', 4));
fprintf('instantaneous gain N_k(inf)/NM(inf) = %s\n', mat2str(N(:, 1).'/NM(1), 5));
fprintf('steady-state gain  N_k(0)/NM(0)    = %s\n\n', mat2str(N(:, end).'/NM(end), 5));

fmt = @(v) strjoin(compose('%.10g', v), ', ');
fprintf('// ---- L1UncertaintyCompensation.mo ----\n');
for k = 1:n, fprintf('parameter Real N%d[4] = {%s};\n', k, fmt(N(k, :))); end
fprintf('parameter Real NM[4] = {%s};\n', fmt(NM));
fprintf('// ---- L1LowPassFilter.mo ----\n');
fprintf('parameter Real bC[1] = {%g};\nparameter Real aC[2] = {1, %g};\n', wc, wc);
