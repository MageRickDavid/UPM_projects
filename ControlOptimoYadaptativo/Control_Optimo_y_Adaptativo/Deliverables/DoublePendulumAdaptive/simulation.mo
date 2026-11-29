within DoublePendulumAdaptive;

model simulation
  DoublePendulumAdaptive.penduloDobleInvertido penduloDobleInvertido(theta10 = 0.05) annotation(
    Placement(transformation(origin = {0, 40}, extent = {{-24, -24}, {24, 24}}, rotation = 0)));
  DoublePendulumAdaptive.LQRControllerDoublePendulum lQRController annotation(
    Placement(transformation(origin = {0, -20}, extent = {{-20, -20}, {20, 20}}, rotation = 180)));
  Modelica.Blocks.Math.Add3 add1 annotation(
    Placement(transformation(origin = {-98, 40}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  DoublePendulumAdaptive.disturbance disturbance1 annotation(
    Placement(transformation(origin = {-153, 48}, extent = {{-15, -15}, {15, 15}}, rotation = 0)));
  DoublePendulumAdaptive.massTrajectory massTrajectory1(deltaM = 1.5, T = 15) annotation(
    Placement(transformation(origin = {-81, 8}, extent = {{-10, -10}, {10, 10}})));
  DoublePendulumAdaptive.yReal yReal1 annotation(
    Placement(transformation(origin = {145, 40}, extent = {{-25, -25}, {25, 25}}, rotation = 0)));
  Modelica.Blocks.Math.Add add(k1 = -1, k2 = +1)  annotation(
    Placement(transformation(origin = {205, -103}, extent = {{-19, -19}, {19, 19}}, rotation = -90)));
  DoublePendulumAdaptive.statePredictor statePredictor1 annotation(
    Placement(transformation(origin = {0, -80}, extent = {{-21, -21}, {21, 21}}, rotation = 0)));
  DoublePendulumAdaptive.L1AdaptationLaw l1AdaptationLaw annotation(
    Placement(transformation(origin = {0, -135}, extent = {{-21, -21}, {21, 21}}, rotation = 180)));
  parameter Real NM[6] = {24.43888836, 295.1293542, 997.9537677, 1501.283683, 2097.668254, 845.3479698} ;
  Modelica.Blocks.Continuous.TransferFunction H1(b = {3.16227766, 0.158113883, -217.1536069, -10.34064795, 2028.835128, 84.53479698}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState)  annotation(
    Placement(transformation(origin = {-100, -110}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H2(b = {7.846957343, 1.110736692, -568.2053823, -342.6085342, 4873.934794, 2028.835128}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState)  annotation(
    Placement(transformation(origin = {-100, -135}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H3(b = {-352.2578585, -3229.01957, -2087.608008, 16201.74311, 860.9911854, 0}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState) annotation(
    Placement(transformation(origin = {-100, -160}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H4(b = {-24.61849162, -353.4887831, -1538.467751, -2007.105541, 407.1589713, 202.8835128}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState)  annotation(
    Placement(transformation(origin = {-100, -185}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H5(b = {411.1455709, 2733.55342, -8893.840391, -45464.22424, -1787.378753, 0}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState) annotation(
    Placement(transformation(origin = {-100, -210}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Continuous.TransferFunction H6(b = {70.65699704, 414.6784207, -2118.462567, -9124.888771, -132.5320186, 101.4417564}, a = NM, initType = Modelica.Blocks.Types.Init.InitialState)  annotation(
    Placement(transformation(origin = {-100, -235}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Math.Sum sigmaM(nin = 6) annotation(
    Placement(transformation(origin = {-140, -172}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  Modelica.Blocks.Sources.Constant r(k = 0)  annotation(
    Placement(transformation(origin = {-170, -215}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Blocks.Math.Feedback rMinusSigmaM annotation(
    Placement(transformation(origin = {-170, -172}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  Modelica.Blocks.Continuous.TransferFunction C(b = {40}, a = {1, 40}, initType = Modelica.Blocks.Types.Init.InitialState) annotation(
    Placement(transformation(origin = {-170, -110}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
equation
  connect(penduloDobleInvertido.dtheta2, lQRController.dtheta2) annotation(
    Line(points = {{26.4, 59.2}, {40, 59.2}, {40, -36}, {22, -36}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dtheta2, yReal1.dtheta2) annotation(
    Line(points = {{26.4, 59.2}, {100, 59.2}, {100, 60}, {117.5, 60}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.xc, lQRController.x) annotation(
    Line(points = {{26.4, 54.4}, {48, 54.4}, {48, -32}, {22, -32}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.xc, yReal1.x) annotation(
    Line(points = {{26.4, 54.4}, {100, 54.4}, {100, 55}, {117.5, 55}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.theta1, lQRController.theta1) annotation(
    Line(points = {{26.4, 49.6}, {56, 49.6}, {56, -28}, {22, -28}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.theta1, yReal1.theta1) annotation(
    Line(points = {{26.4, 49.6}, {100, 49.6}, {100, 50}, {117.5, 50}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dtheta1, lQRController.dtheta1) annotation(
    Line(points = {{26.4, 40}, {64, 40}, {64, -20}, {22, -20}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dtheta1, yReal1.dtheta1) annotation(
    Line(points = {{26.4, 40}, {100, 40}, {100, 40}, {117.5, 40}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.theta2, lQRController.theta2) annotation(
    Line(points = {{26.4, 30.4}, {72, 30.4}, {72, -12}, {22, -12}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.theta2, yReal1.theta2) annotation(
    Line(points = {{26.4, 30.4}, {100, 30.4}, {100, 30}, {117.5, 30}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dxc, lQRController.dx) annotation(
    Line(points = {{26.4, 20.8}, {80, 20.8}, {80, -4}, {22, -4}}, color = {0, 0, 127}));
  connect(penduloDobleInvertido.dxc, yReal1.dx) annotation(
    Line(points = {{26.4, 20.8}, {100, 20.8}, {100, 20}, {117.5, 20}}, color = {0, 0, 127}));
  connect(massTrajectory1.dm, penduloDobleInvertido.dm) annotation(
    Line(points = {{-70, 8}, {-35, 8}, {-35, 30.4}, {-26.4, 30.4}}, color = {0, 0, 127}));
  connect(add1.y, penduloDobleInvertido.F) annotation(
    Line(points = {{-87, 40}, {-26.4, 40}}, color = {0, 0, 127}));
  connect(disturbance1.F_noise, add1.u1) annotation(
    Line(points = {{-136.5, 48}, {-110, 48}}, color = {0, 0, 127}));
  connect(lQRController.F, add1.u2) annotation(
    Line(points = {{-22, -20}, {-115, -20}, {-115, 40}, {-110, 40}}, color = {0, 0, 127}));
  connect(yReal1.y, add.u1) annotation(
    Line(points = {{172.5, 40}, {216, 40}, {216, -80}}, color = {0, 0, 127}));
  connect(statePredictor1.yHat, add.u2) annotation(
    Line(points = {{23.1, -80}, {194, -80}}, color = {0, 0, 127}));
  connect(add.y, l1AdaptationLaw.yTilde) annotation(
    Line(points = {{205, -124}, {205, -135}, {23.1, -135}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat, statePredictor1.sigmaHat) annotation(
    Line(points = {{-23.1, -135}, {-60, -135}, {-60, -88.4}, {-23.1, -88.4}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat[1], H1.u) annotation(
    Line(points = {{-23.1, -135}, {-80, -135}, {-80, -110}, {-88, -110}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat[2], H2.u) annotation(
    Line(points = {{-23.1, -135}, {-80, -135}, {-80, -135}, {-88, -135}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat[3], H3.u) annotation(
    Line(points = {{-23.1, -135}, {-80, -135}, {-80, -160}, {-88, -160}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat[4], H4.u) annotation(
    Line(points = {{-23.1, -135}, {-80, -135}, {-80, -185}, {-88, -185}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat[5], H5.u) annotation(
    Line(points = {{-23.1, -135}, {-80, -135}, {-80, -210}, {-88, -210}}, color = {0, 0, 127}));
  connect(l1AdaptationLaw.sigmaHat[6], H6.u) annotation(
    Line(points = {{-23.1, -135}, {-80, -135}, {-80, -235}, {-88, -235}}, color = {0, 0, 127}));
  connect(H1.y, sigmaM.u[1]) annotation(
    Line(points = {{-111, -110}, {-120, -110}, {-120, -172}, {-128, -172}}, color = {0, 0, 127}));
  connect(H2.y, sigmaM.u[2]) annotation(
    Line(points = {{-111, -135}, {-120, -135}, {-120, -172}, {-128, -172}}, color = {0, 0, 127}));
  connect(H3.y, sigmaM.u[3]) annotation(
    Line(points = {{-111, -160}, {-120, -160}, {-120, -172}, {-128, -172}}, color = {0, 0, 127}));
  connect(H4.y, sigmaM.u[4]) annotation(
    Line(points = {{-111, -185}, {-120, -185}, {-120, -172}, {-128, -172}}, color = {0, 0, 127}));
  connect(H5.y, sigmaM.u[5]) annotation(
    Line(points = {{-111, -210}, {-120, -210}, {-120, -172}, {-128, -172}}, color = {0, 0, 127}));
  connect(H6.y, sigmaM.u[6]) annotation(
    Line(points = {{-111, -235}, {-120, -235}, {-120, -172}, {-128, -172}}, color = {0, 0, 127}));
  connect(r.y, rMinusSigmaM.u1) annotation(
    Line(points = {{-170, -204}, {-170, -180}}, color = {0, 0, 127}));
  connect(sigmaM.y, rMinusSigmaM.u2) annotation(
    Line(points = {{-151, -172}, {-162, -172}}, color = {0, 0, 127}));
  connect(rMinusSigmaM.y, C.u) annotation(
    Line(points = {{-170, -163}, {-170, -122}}, color = {0, 0, 127}));
  connect(C.y, add1.u3) annotation(
    Line(points = {{-170, -99}, {-170, 32}, {-110, 32}}, color = {0, 0, 127}));
  connect(C.y, statePredictor1.u) annotation(
    Line(points = {{-170, -99}, {-170, -71.6}, {-23.1, -71.6}}, color = {0, 0, 127}));
  annotation(
    experiment(StartTime = 0, StopTime = 30, Tolerance = 1e-06, Interval = 0.01),
    Diagram(coordinateSystem(extent = {{-200, -240}, {240, 100}})));
end simulation;