within DoublePendulumAdaptive;

model massTrajectory
  parameter Real deltaM = 1.5 ;
  parameter Real T = 15 ;

  Modelica.Blocks.Interfaces.RealOutput dm annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

protected
  Real s = min(time, T)/T;

equation
  dm = deltaM*(10*s^3 - 15*s^4 + 6*s^5);

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{40, 10}, {95, -10}}, textString = "dm", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
end massTrajectory;
