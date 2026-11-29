within simplePendulumAdaptive;

partial model L1NominalModel "Reference model (Am, bm, cm): LQR closed loop of the linearized pendulum at l = l0"
  parameter Real m = 2 "Pendulum mass [kg]";
  parameter Real M = 5 "Cart mass [kg]";
  parameter Real l0 = 2 "Nominal pendulum length [m]";
  parameter Real b = 1 "Cart friction [N.s/m]";
  parameter Real g = 9.81 "Gravity [m/s2]";
  parameter Real K[4] = {-10, -15.8194, 252.8571, 64.3126} "LQR gain, F_LQR = -K*{x, dx, theta, dtheta}";
  parameter Real cm[4] = K "Output vector y = cm'*x (cm'*bm must be nonzero)";
protected
  parameter Real A0[4, 4] = [0, 1, 0, 0; 0, -b/M, m*g/M, 0; 0, 0, 0, 1; 0, -b/(M*l0), (M + m)*g/(M*l0), 0];
  parameter Real bm[4] = {0, 1/M, 0, 1/(M*l0)};
  parameter Real Am[4, 4] = A0 - outerProduct(bm, K) "Desired closed loop";
end L1NominalModel;
