within DoublePendulumAdaptive;

model LQRControllerDoublePendulum
  Modelica.Blocks.Interfaces.RealInput dtheta2 annotation(Placement(visible = true, iconTransformation(origin = {-110, 80}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput x annotation(Placement(visible = true, iconTransformation(origin = {-110, 60}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput theta1 annotation(Placement(visible = true, iconTransformation(origin = {-110, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput dtheta1 annotation(Placement(visible = true, iconTransformation(origin = {-110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput theta2 annotation(Placement(visible = true, iconTransformation(origin = {-110, -40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealInput dx annotation(Placement(visible = true, iconTransformation(origin = {-110, -80}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

  Modelica.Blocks.Interfaces.RealOutput F annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

equation
  F = -(3.16227766*x
      + 7.846957343*dx
      - 352.2578585*theta1
      - 24.61849162*dtheta1
      + 411.1455709*theta2
      + 70.65699704*dtheta2);

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      // Input labels: just inside the left edge, same y as each pin
      Text(extent = {{-95, 90}, {-40, 70}},   textString = "dtheta2", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 70}, {-40, 50}},   textString = "x",       horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 50}, {-40, 30}},   textString = "theta1",  horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, 10}, {-40, -10}},  textString = "dtheta1", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, -30}, {-40, -50}}, textString = "theta2",  horizontalAlignment = TextAlignment.Left),
      Text(extent = {{-95, -70}, {-40, -90}}, textString = "dx",      horizontalAlignment = TextAlignment.Left),
      // Output label: just inside the right edge
      Text(extent = {{40, 10}, {95, -10}},    textString = "F",       horizontalAlignment = TextAlignment.Right),
      // Instance name above the block
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
end LQRControllerDoublePendulum;
