within simplePendulumAdaptive;

model L1AdaptationLaw

  parameter Real Ts = 0.002 "Adaptation sampling period T [s]";
  parameter Real gain[4] = {-1.459, -12.933, -2.539, -1.190} "Adaptation gain (column)";

  Modelica.Blocks.Interfaces.RealInput yTilde "yHat - y" annotation(Placement(visible = true, iconTransformation(origin = {-110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealOutput sigmaHat[4] "Adaptive parameters (held between samples)" annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

  discrete Real sigmaD[4](each start = 0, each fixed = true);
equation
  when sample(0, Ts) then
    sigmaD = gain*yTilde;
  end when;
  sigmaHat = sigmaD;

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{-95, 10}, {-30, -10}}, textString = "yTilde", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{20, 10}, {95, -10}}, textString = "sigmaHat", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
end L1AdaptationLaw;
