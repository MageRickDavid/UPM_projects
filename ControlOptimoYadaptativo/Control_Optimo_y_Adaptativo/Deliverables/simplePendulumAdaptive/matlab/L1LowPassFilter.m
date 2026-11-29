function [C, info] = L1LowPassFilter(wc, M, T, wd)
%L1LOWPASSFILTER First-order L1 filter C(s) = wc/(s + wc) and its checks.
%   wc : bandwidth [rad/s]
%   M  : M(s) from L1OutputTF (for C/M)
%   T  : adaptation period [s] (sigmaHat jumps every T -> Nyquist pi/T)
%   wd : disturbance frequency [rad/s]
C = tf(wc, [1 wc]);
CM = minreal(C/M, 1e-6);
[nCM, dCM] = tfdata(CM, 'v');

info.C0       = dcgain(C);                       % must be 1 (no steady-state error)
info.CdivM    = CM;
info.CdivM0   = dcgain(CM);
info.proper   = isproper(CM);
info.relDegC  = 1;
info.relDegCM = (numel(dCM) - find(dCM, 1)) - (numel(nCM) - find(nCM, 1));
info.wNyq     = pi/T;
info.wAm      = max(abs(pole(M)));               % fastest reference-model pole
Cd = freqresp(C, wd);  Cn = freqresp(C, info.wNyq);
info.magWd    = abs(Cd);   info.phaseWd = angle(Cd)*180/pi;
info.magNyq   = abs(Cn);
info.alpha    = exp(-wc*T);                      % one-sample ZOH update u+ = a*u + (1-a)*(r-sigma_m)
end
