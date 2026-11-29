function [Am, bm, cm, A0] = L1NominalModel(p)
%L1NOMINALMODEL Reference model (Am, bm, cm) of the L1 architecture.
%   LQR closed loop of the cart-pendulum linearized at l = l0.
%   p is a struct with fields m, M, l0, b, g, K (1x4 row, F_LQR = -K*x).
%   State x = [x; dx; theta; dtheta].  Output y = cm'*x with cm = K'.
A0 = [0, 1,             0,                    0;
      0, -p.b/p.M,      p.m*p.g/p.M,          0;
      0, 0,             0,                    1;
      0, -p.b/(p.M*p.l0), (p.M+p.m)*p.g/(p.M*p.l0), 0];
bm = [0; 1/p.M; 0; 1/(p.M*p.l0)];
K  = p.K(:).';
Am = A0 - bm*K;
cm = K.';
assert(all(real(eig(Am)) < 0), 'Am is not Hurwitz');
assert(abs(cm.'*bm) > 1e-12, 'cm''*bm must be nonzero');
end
