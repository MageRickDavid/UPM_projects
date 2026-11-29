within simplePendulumAdaptive;

model L1OutputMap "Plant output y = cm'*x"
  extends L1NominalModel;
  Modelica.Blocks.Interfaces.RealInput dx annotation(Placement(visible = true, iconTransformation(origin = {-110, 80}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput x annotation(Placement(visible = true, iconTransformation(origin = {-110, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput dtheta annotation(Placement(visible = true, iconTransformation(origin = {-110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput theta annotation(Placement(visible = true, iconTransformation(origin = {-110, -80}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealOutput y annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
equation
  y = cm*{x, dx, theta, dtheta};
annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{-20, 60}, {90, 30}}, textString = "cm'x"),
      Text(extent = {{-95, 90}, {-40, 70}}, textString = "dx", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 50}, {-40, 30}}, textString = "x", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 10}, {-40, -10}}, textString = "dtheta", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, -70}, {-40, -90}}, textString = "theta", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{40, 10}, {95, -10}}, textString = "y", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
end L1OutputMap;
