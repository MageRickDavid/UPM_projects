within LQRDoublePendulum;

model LQRControllerDoublePendulum
  Modelica.Blocks.Interfaces.RealInput x;
  Modelica.Blocks.Interfaces.RealInput dx;
  Modelica.Blocks.Interfaces.RealInput theta1;
  Modelica.Blocks.Interfaces.RealInput dtheta1;
  Modelica.Blocks.Interfaces.RealInput theta2;
  Modelica.Blocks.Interfaces.RealInput dtheta2;

  Modelica.Blocks.Interfaces.RealOutput F;

equation
  // LQR gain, Q = diag([10 10 100 10 100 10]), R = 1  ->  F = -K*[x dx theta1 dtheta1 theta2 dtheta2]
  F = -(3.16227766*x
      + 7.846957343*dx
      - 352.2578585*theta1
      - 24.61849162*dtheta1
      + 411.1455709*theta2
      + 70.65699704*dtheta2);
end LQRControllerDoublePendulum;