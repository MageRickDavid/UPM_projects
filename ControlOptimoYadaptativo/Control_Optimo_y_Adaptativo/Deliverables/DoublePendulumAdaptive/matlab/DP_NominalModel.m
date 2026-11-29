function [A0, bm] = DP_NominalModel(p)
%DP_NOMINALMODEL Linearization of the double inverted pendulum on a cart
%   (penduloDobleInvertido.mo) at the upright equilibrium.
%   p: struct with fields mc, m1, m2, l1, l2, b, g.
%   State x = [xc; dxc; theta1; dtheta1; theta2; dtheta2], input F.
%   Linearized equations (q = [xc; theta1; theta2]):
%     (mc+m1+m2)*xc'' + l1*(m1+m2)*th1'' + l2*m2*th2'' = F - b*xc'
%     (m1+m2)*xc''    + l1*(m1+m2)*th1'' + l2*m2*th2'' = g*(m1+m2)*th1
%     xc''            + l1*th1''         + l2*th2''    = g*th2
Mq = [p.mc + p.m1 + p.m2, p.l1*(p.m1 + p.m2), p.l2*p.m2;
      p.m1 + p.m2,        p.l1*(p.m1 + p.m2), p.l2*p.m2;
      1,                  p.l1,               p.l2];
Kq = diag([0, p.g*(p.m1 + p.m2), p.g]);    % position terms on the right side
Dq = diag([-p.b, 0, 0]);                   % velocity terms on the right side
Fq = [1; 0; 0];                            % force enters the cart equation

accPos = Mq\Kq;  accVel = Mq\Dq;  accF = Mq\Fq;
pos = [1 3 5];  vel = [2 4 6];
A0 = zeros(6);  bm = zeros(6, 1);
A0(pos, vel) = eye(3);
A0(vel, pos) = accPos;
A0(vel, vel) = accVel;
bm(vel)      = accF;
end
