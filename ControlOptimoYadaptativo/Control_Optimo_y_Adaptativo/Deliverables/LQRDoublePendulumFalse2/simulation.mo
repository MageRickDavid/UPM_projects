within LQRDoublePendulum;

model simulation
  penduloDobleInvertido penduloDobleInvertido annotation(
    Placement(transformation(origin = {6, 38}, extent = {{-36, -36}, {36, 36}})));
  LQRControllerDoublePendulum lQRControllerDoublePendulum annotation(
    Placement(transformation(origin = {9, -57}, extent = {{-41, -41}, {41, 41}}, rotation = 180)));
  disturbance disturbance annotation(
    Placement(transformation(origin = {-166, 44}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add annotation(
    Placement(transformation(origin = {-92, 38}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(penduloDobleInvertido.dxc, lQRControllerDoublePendulum.dx) annotation(
    Line(points = {{46, 10}, {72, 10}, {72, -24}, {54, -24}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.theta2, lQRControllerDoublePendulum.theta2) annotation(
    Line(points = {{46, 24}, {80, 24}, {80, -42}, {54, -42}, {54, -40}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dtheta1, lQRControllerDoublePendulum.dtheta1) annotation(
    Line(points = {{46, 38}, {86, 38}, {86, -56}, {54, -56}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.theta1, lQRControllerDoublePendulum.theta1) annotation(
    Line(points = {{46, 52}, {92, 52}, {92, -74}, {54, -74}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.xc, lQRControllerDoublePendulum.x) annotation(
    Line(points = {{46, 60}, {98, 60}, {98, -84}, {54, -84}, {54, -82}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dtheta2, lQRControllerDoublePendulum.dtheta2) annotation(
    Line(points = {{46, 66}, {110, 66}, {110, -96}, {54, -96}, {54, -90}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.F, add.y) annotation(
    Line(points = {{-34, 38}, {-80, 38}}, color = {0, 0, 127}));
  connect(lQRControllerDoublePendulum.F, add.u2) annotation(
    Line(points = {{-36, -56}, {-130, -56}, {-130, 32}, {-104, 32}}, color = {0, 0, 127}));
  connect(add.u1, disturbance.F_noise) annotation(
    Line(points = {{-104, 44}, {-154, 44}}, color = {0, 0, 127}));
end simulation;