within simplePendulumAdaptive;

model LQRController
  Modelica.Blocks.Interfaces.RealInput x annotation(Placement(visible = true, iconTransformation(origin = {-110, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput dx annotation(Placement(visible = true, iconTransformation(origin = {-110, 80}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput theta annotation(Placement(visible = true, iconTransformation(origin = {-110, -80}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput dtheta annotation(Placement(visible = true, iconTransformation(origin = {-110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealOutput F  annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

equation
F = 10*x
  + 15.8194*dx
  - 252.8571*theta
  - 64.3126*dtheta;

annotation(
    Icon(graphics = {
     Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern =FillPattern.Solid),
      // Input labels: placed just inside the left edge, same y as each pin
      Text(extent = {{-95, 90}, {-40, 70}},   textString = "dx",     horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 50}, {-40, 30}},   textString = "x",      horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 10}, {-40, -10}},  textString = "dtheta", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, -70}, {-40, -90}}, textString = "theta",  horizontalAlignment = TextAlignment.Left),
      // Output label: just inside the right edge
      Text(extent = {{40, 10}, {95, -10}},    textString = "F",      horizontalAlignment = TextAlignment.Right),
      // Instance name above the block (e.g. "lQRController1")
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
      
end LQRController;