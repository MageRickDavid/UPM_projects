within DoublePendulumAdaptive;

model statePredictor 
  parameter Real Am[6, 6] = [
    0, 1, 0, 0, 0, 0;
    -1.58113883, -3.973478671, 174.1669292, 12.30924581, -205.5727854, -35.32849852;
    0, 0, 0, 1, 0, 0;
    2.635231383, 6.622464452, -257.5782154, -20.51540968, 326.2713091, 58.88083087;
    0, 0, 0, 0, 0, 1;
    0, 0, -32.7, 0, 32.7, 0] ;
  parameter Real bm[6] = {0, 0.5, 0, -0.8333333333, 0, 0};
  parameter Real cm[6] = {3.16227766, 7.846957343, -352.2578585, -24.61849162, 411.1455709, 70.65699704};
  parameter Real xHat0[6] = {0, 0, 0.0, 0, 0, 0} ;

  Modelica.Blocks.Interfaces.RealInput u "Adaptive control u_ad [N]" annotation(Placement(visible = true, iconTransformation(origin = {-110, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput sigmaHat[6] "Adaptive parameters" annotation(Placement(visible = true, iconTransformation(origin = {-110, -40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealOutput yHat "Predicted output" annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Real xHat[6](start = xHat0, each fixed = true) "Predicted state";

equation
  der(xHat) = Am*xHat + bm*u + sigmaHat;
  yHat = cm*xHat;

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{-80, 30}, {80, -30}}, textString = "predictor"),
      Text(extent = {{-95, 50}, {-40, 30}}, textString = "u", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, -30}, {-20, -50}}, textString = "sigmaHat", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{40, 10}, {95, -10}}, textString = "yHat", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
end statePredictor;
