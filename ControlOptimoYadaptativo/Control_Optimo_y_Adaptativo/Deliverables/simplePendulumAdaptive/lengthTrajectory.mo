within simplePendulumAdaptive;

model lengthTrajectory
  parameter Real deltaL = 2 "Final length change [m]";
  parameter Real T = 60 "Duration [s]";

  Modelica.Blocks.Interfaces.RealOutput dl annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

protected
  Real s = min(time, T)/T "Normalized time, 0..1";

equation
  // Quintic: dl(0) = 0, dl(T) = deltaL, velocity and acceleration = 0 at t = 0 and t = T
  dl = deltaL*(10*s^3 - 15*s^4 + 6*s^5);

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{40, 10}, {95, -10}}, textString = "dl", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));

end lengthTrajectory;
