within simplePendulumAdaptive;

model statePredictor
  parameter Real m = 2 "Pendulum mass [kg]";
  parameter Real M = 5 "Cart mass [kg]";
  parameter Real l0 = 2 "Nominal pendulum length [m]";
  parameter Real b = 1 "Cart friction [N.s/m]";
  parameter Real g = 9.81 "Gravity [m/s2]";
  parameter Real K[1, 4] = [-10, -15.8194, 252.8571, 64.3126] "LQR gain (row), F_LQR = -K*x";
  parameter Real cm[4, 1] = transpose(K) "Output vector (column), y = cm'*x (cm'*bm must be nonzero)";

  parameter Real A0[4, 4] = [0, 1, 0, 0;
                             0, -b/M, m*g/M, 0;
                             0, 0, 0, 1;
                             0, -b/(M*l0), (M + m)*g/(M*l0), 0];
  parameter Real bm[4, 1] = [0;
                             1/M;
                             0;
                             1/(M*l0)];

  parameter Real Am[4, 4] = A0 - bm*K "Desired closed loop";

  parameter Real xHat0[4, 1] = [0; 0; 0.087; 0] "Initial predictor state {x, dx, theta, dtheta}";
  Modelica.Blocks.Interfaces.RealInput u "Adaptive control u_ad [N]" annotation(Placement(visible = true, iconTransformation(origin = {-110, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput sigmaHat[4] "Adaptive parameters" annotation(Placement(visible = true, iconTransformation(origin = {-110, -40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealOutput yHat "Predicted output" annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Real xHat[4, 1](start = xHat0, each fixed = true) "Predicted state {x, dx, theta, dtheta}";

equation
  // sigmaHat is a vector connector (size 4); matrix() turns it into a 4x1 column
  der(xHat) = Am*xHat + bm*u + matrix(sigmaHat);
  // cm'*xHat is a 1x1 matrix; scalar() extracts the number
  yHat = scalar(transpose(cm)*xHat);

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{-80, 90}, {80, 60}}, textString = "Predictor"),
      Text(extent = {{-95, 50}, {-40, 30}}, textString = "u", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, -30}, {-20, -50}}, textString = "sigmaHat", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{40, 10}, {95, -10}}, textString = "yHat", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));

end statePredictor;
