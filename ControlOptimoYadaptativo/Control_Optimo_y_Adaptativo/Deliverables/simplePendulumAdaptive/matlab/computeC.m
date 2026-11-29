%COMPUTEC Low-pass filter C(s) of the L1 control law, checks and plots.
p.m = 2; p.M = 5; p.l0 = 2; p.b = 1; p.g = 9.81;
p.K = [-10, -15.8194, 252.8571, 64.3126];
T  = 0.002;            % adaptation period [s]
wd = 2*pi*1.0;         % disturbance frequency [rad/s] (f_noise = 1 Hz)
wc = 40;               % filter bandwidth [rad/s]

[Am, bm, cm] = L1NominalModel(p);
M = L1OutputTF(Am, bm, cm);
[C, ic] = L1LowPassFilter(wc, M, T, wd);

fprintf('--- C(s) ---\n');
C
fprintf('C(0) = %.4f\n', ic.C0);
fprintf('|C(j wd)| = %.4f, phase = %.2f deg   (wd = %.3f rad/s, disturbance passes -> cancelled)\n', ic.magWd, ic.phaseWd, wd);
fprintf('|C(j pi/T)| = %.4f              (pi/T = %.1f rad/s, sample jumps of sigmaHat blocked)\n', ic.magNyq, ic.wNyq);
fprintf('wc / fastest pole of Am = %.1f / %.2f = %.1f\n', wc, ic.wAm, wc/ic.wAm);
fprintf('one sample: u+ = %.5f u + %.5f (r - sigma_m)\n\n', ic.alpha, 1 - ic.alpha);

fprintf('--- C(s)/M(s) ---\n');
CdivM = ic.CdivM
fprintf('proper: %d, relative degree %d, C(0)/M(0) = %.4f\n\n', ic.proper, ic.relDegCM, ic.CdivM0);

fprintf('Modelica.Blocks.Continuous.TransferFunction C(b = {%g}, a = {1, %g});\n', wc, wc);

% Plots
figure('Name', 'L1 filter');
bodemag(C, M, ic.CdivM, {1e-2, 1e4}); grid on
legend('C(s)', 'M(s)', 'C(s)/M(s)', 'Location', 'southwest');
xline(wd, '--', 'disturbance', 'HandleVisibility', 'off');
xline(ic.wNyq, '--', '\pi/T', 'HandleVisibility', 'off');
xline(wc, ':', '\omega_c', 'HandleVisibility', 'off');
title(sprintf('L1 low-pass filter, \\omega_c = %g rad/s', wc));

figure('Name', 'C(s) for several wc');
hold on
for w = [10 20 40 80 160]
    bodemag(tf(w, [1 w]), {1e-1, 1e4});
end
grid on; legend(compose('\\omega_c = %d', [10 20 40 80 160]), 'Location', 'southwest');
xline(wd, '--', 'disturbance', 'HandleVisibility', 'off');
xline(pi/T, '--', '\pi/T', 'HandleVisibility', 'off');
title('Choice of \omega_c');
