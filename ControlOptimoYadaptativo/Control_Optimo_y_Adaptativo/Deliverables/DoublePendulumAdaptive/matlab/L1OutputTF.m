function [M, H, info] = L1OutputTF(Am, bm, cm)
%L1OUTPUTTF Transfer functions seen from the output y = cm'*x of the reference model.
%   M(s) = cm'*(sI-Am)^-1*bm          (1x1 tf)  input u      -> y
%   H(s) = cm'*(sI-Am)^-1             (1xn tf)  sigmaHat(k)  -> y
%   All share the denominator det(sI-Am) (no cancellation is done).
%   info: cm'*bm, zeros of M, relative degree, M(0) and the checks
%     C1: cm'*bm ~= 0  (relative degree 1 -> C(s)/M(s) proper with first-order C)
%     C2: M(s) minimum phase (its zeros become poles of the controller)
n  = size(Am, 1);
cm = cm(:);
M  = tf(ss(Am, bm, cm.', 0));
H  = tf(ss(Am, eye(n), cm.', zeros(1, n)));

[num, den] = tfdata(M, 'v');
lead = find(abs(num) > 1e-9*max(abs(num)), 1);
info.cmbm   = cm.'*bm;
info.numM   = num(lead:end);
info.den    = den;
info.zeros  = roots(info.numM);
info.poles  = roots(den);
info.relDeg = (numel(den) - 1) - (numel(info.numM) - 1);
info.M0     = dcgain(M);
info.C1     = abs(info.cmbm) > 1e-9;
info.C2     = all(real(info.zeros) < -1e-9);
end
