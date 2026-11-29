within simplePendulumAdaptive;

model simulation
  simplePendulumAdaptive.penduloInvertido penduloInvertido annotation(
    Placement(transformation(origin = {2, 40}, extent = {{-24, -24}, {24, 24}})));
  simplePendulumAdaptive.LQRController lQRController annotation(
    Placement(transformation(origin = {-4, -16}, extent = {{-20, -20}, {20, 20}}, rotation = 180)));
  Modelica.Blocks.Math.Add3 add1 "F = disturbance + F_LQR + u_L1" annotation(
    Placement(transformation(origin = {-98, 40}, extent = {{-10, -10}, {10, 10}})));
  disturbance disturbance1 annotation(
    Placement(transformation(origin = {-161, 67}, extent = {{-15, -15}, {15, 15}})));
  lengthTrajectory lengthTrajectory1(deltaL = 2, T = 60) annotation(
    Placement(transformation(origin = {-87, 6}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add(k1 = -1, k2 = +1)  annotation(
    Placement(transformation(origin = {210, -96}, extent = {{-14, -14}, {14, 14}}, rotation = -90)));
  yReal yReal1 annotation(
    Placement(transformation(origin = {145, 39}, extent = {{-25, -25}, {25, 25}})));
  statePredictor statePredictor1 annotation(
    Placement(transformation(origin = {47, -79}, extent = {{-21, -21}, {21, 21}})));
  L1AdaptationLaw l1AdaptationLaw annotation(
    Placement(transformation(origin = {31, -149}, extent = {{-21, -21}, {21, 21}}, rotation = 180)));
  // ---- L1 control law in the s domain (coefficients from matlab/computeSigmaM.m) ----
  // sigmaM(s) = sum_k Nk(s)/NM(s)*sigmaHat_k(s),   u(s) = C(s)*(r(s) - sigmaM(s))
  parameter Real NM[4] = {3.26738, 23.28571, 15.5188314, 9.81} "Numerator of M(s) = cm'(sI-Am)^-1 bm";
  Modelica.Blocks.Continuous.TransferFunction H1(b = {-10, -2, 68.67, 9.81}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState) "N1/NM" annotation(
    Placement(transformation(origin = {-100, -110}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H2(b = {-15.8194, -16.43126, 83.3461098, 68.67}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState) "N2/NM" annotation(
    Placement(transformation(origin = {-100, -135}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H3(b = {252.8571, 430.1307186, 23.8506606, 0}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState) "N3/NM" annotation(
    Placement(transformation(origin = {-100, -160}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H4(b = {64.3126, 265.71962, -11.5039056, -39.24}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState) "N4/NM" annotation(
    Placement(transformation(origin = {-100, -185}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Math.Sum sigmaM(nin = 4) "sigmaM = sum of the four Hk outputs" annotation(
    Placement(transformation(origin = {-140, -147}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Sources.Constant r(k = 0) "Reference (regulation)" annotation(
    Placement(transformation(origin = {-170, -185}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Blocks.Math.Feedback rMinusSigmaM "r - sigmaM" annotation(
    Placement(transformation(origin = {-170, -147}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Blocks.Continuous.TransferFunction C(b = {40}, a = {1, 40}, initType = Modelica.Blocks.Types.Init.InitialState) "C(s) = 40/(s+40)" annotation(
    Placement(transformation(origin = {-170, -100}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
equation
  connect(lengthTrajectory1.dl, penduloInvertido.dl) annotation(
    Line(points = {{-76, 6}, {-35, 6}, {-35, 30}, {-24, 30}}, color = {0, 0, 127}));
  connect(penduloInvertido.theta, lQRController.theta) annotation(
    Line(points = {{28, 21}, {60, 21}, {60, 0}, {18, 0}}, color = {0, 0, 127}));
  connect(penduloInvertido.dtheta, lQRController.dtheta) annotation(
    Line(points = {{28, 40}, {72, 40}, {72, -16}, {18, -16}}, color = {0, 0, 127}));
  connect(penduloInvertido.x, lQRController.x) annotation(
    Line(points = {{28, 50}, {80, 50}, {80, -24}, {18, -24}}, color = {0, 0, 127}));
  connect(penduloInvertido.dx, lQRController.dx) annotation(
    Line(points = {{28, 59}, {90, 59}, {90, -32}, {18, -32}}, color = {0, 0, 127}));
  connect(add1.y, penduloInvertido.F) annotation(
    Line(points = {{-86, 40}, {-24, 40}}, color = {0, 0, 127}));
  connect(lQRController.F, add1.u2) annotation(
    Line(points = {{-26, -16}, {-140, -16}, {-140, 40}, {-110, 40}}, color = {0, 0, 127}));
  connect(add1.u1, disturbance1.F_noise) annotation(
    Line(points = {{-110, 48}, {-120, 48}, {-120, 67}, {-144.5, 67}}, color = {0, 0, 127}));
  connect(add.u1, yReal1.y) annotation(
    Line(points = {{218, -79}, {218, 39}, {172.5, 39}}, color = {0, 0, 127}));
  connect(yReal1.dx, penduloInvertido.dx) annotation(
    Line(points = {{117.5, 59}, {28, 59}, {28, 60}}, color = {0, 0, 127}));
  connect(yReal1.x, penduloInvertido.x) annotation(
    Line(points = {{117.5, 49}, {76, 49}, {76, 50}, {28, 50}}, color = {0, 0, 127}));
  connect(yReal1.dtheta, penduloInvertido.dtheta) annotation(
    Line(points = {{117.5, 39}, {76, 39}, {76, 40}, {28, 40}}, color = {0, 0, 127}));
  connect(yReal1.theta, penduloInvertido.theta) annotation(
    Line(points = {{117.5, 19}, {76, 19}, {76, 20}, {28, 20}}, color = {0, 0, 127}));
// ---- L1 control law ----
  connect(H1.y, sigmaM.u[1]) annotation(
    Line(points = {{-111, -110}, {-120, -110}, {-120, -147}, {-128, -147}}, color = {0, 0, 127}));
  connect(H2.y, sigmaM.u[2]) annotation(
    Line(points = {{-111, -135}, {-120, -135}, {-120, -147}, {-128, -147}}, color = {0, 0, 127}));
  connect(H3.y, sigmaM.u[3]) annotation(
    Line(points = {{-111, -160}, {-120, -160}, {-120, -147}, {-128, -147}}, color = {0, 0, 127}));
  connect(H4.y, sigmaM.u[4]) annotation(
    Line(points = {{-111, -185}, {-120, -185}, {-120, -147}, {-128, -147}}, color = {0, 0, 127}));
  connect(r.y, rMinusSigmaM.u1) annotation(
    Line(points = {{-170, -174}, {-170, -155}}, color = {0, 0, 127}));
  connect(sigmaM.y, rMinusSigmaM.u2) annotation(
    Line(points = {{-151, -147}, {-162, -147}}, color = {0, 0, 127}));
  connect(rMinusSigmaM.y, C.u) annotation(
    Line(points = {{-170, -138}, {-170, -112}}, color = {0, 0, 127}));
  connect(C.y, add1.u3) annotation(
    Line(points = {{-170, -89}, {-170, 32}, {-110, 32}}, color = {0, 0, 127}));
  connect(C.y, statePredictor1.u) annotation(
    Line(points = {{-170, -89}, {-170, -71}, {24, -71}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.yTilde, add.y) annotation(
    Line(points = {{54, -149}, {210, -149}, {210, -111}}, color = {0, 0, 127}));
  connect(statePredictor1.yHat, add.u2) annotation(
    Line(points = {{70, -79}, {202, -79}}, color = {0, 0, 127}));
  connect(H4.u, l1AdaptationLaw.sigmaHat[4]) annotation(
    Line(points = {{-88, -184}, {-70, -184}, {-70, -149}, {8, -149}}, color = {0, 0, 127}));
  connect(H3.u, l1AdaptationLaw.sigmaHat[3]) annotation(
    Line(points = {{-88, -160}, {-70, -160}, {-70, -149}, {8, -149}}, color = {0, 0, 127}));
  connect(H2.u, l1AdaptationLaw.sigmaHat[2]) annotation(
    Line(points = {{-88, -134}, {-71, -134}, {-71, -149}, {8, -149}}, color = {0, 0, 127}));
  connect(H1.u, l1AdaptationLaw.sigmaHat[1]) annotation(
    Line(points = {{-88, -110}, {-70, -110}, {-70, -149}, {8, -149}}, color = {0, 0, 127}));
  connect(statePredictor1.sigmaHat, l1AdaptationLaw.sigmaHat) annotation(
    Line(points = {{24, -87}, {-42, -87}, {-42, -149}, {8, -149}}, color = {0, 0, 127}, thickness = 0.5));
  annotation(
    experiment(StartTime = 0, StopTime = 80, Tolerance = 1e-06, Interval = 0.01));
end simulation;