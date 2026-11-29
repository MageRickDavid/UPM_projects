%COMPUTEM M(s) = cm'*(sI-Am)^-1*bm for cm = K' and comparison with other outputs.
p.m = 2; p.M = 5; p.l0 = 2; p.b = 1; p.g = 9.81;
p.K = [-10, -15.8194, 252.8571, 64.3126];
[Am, bm, cm] = L1NominalModel(p);

[M, H, info] = L1OutputTF(Am, bm, cm);
fprintf('--- cm = K'' ---\n');
M
fprintf('cm''*bm = %.4f   (C1: %d, relative degree %d)\n', info.cmbm, info.C1, info.relDeg);
fprintf('zeros of M = %s   (C2: %d)\n', mat2str(info.zeros.', 4), info.C2);
fprintf('poles of M = %s\n', mat2str(info.poles.', 4));
fprintf('M(0) = %.4f\n\n', info.M0);

% Other candidates for the output y = cm'*x   (x = [x; dx; theta; dtheta])
P = lyap(Am.', eye(4));
cand = {'dx',            [0 1 0 0];
        'dtheta',        [0 0 0 1];
        'theta+dtheta',  [0 0 1 1];
        '[1 1 1 1]x',    [1 1 1 1];
        'bm''*P*x',      (bm.'*P);
        'K*x',           p.K};
fprintf('%-14s %9s %4s %4s  %s\n', 'output', 'cm''*bm', 'C1', 'C2', 'zeros of M(s)');
for k = 1:size(cand, 1)
    [~, ~, ik] = L1OutputTF(Am, bm, cand{k, 2});
    fprintf('%-14s %9.4f %4d %4d  %s\n', cand{k, 1}, ik.cmbm, ik.C1, ik.C2, mat2str(ik.zeros.', 3));
end
