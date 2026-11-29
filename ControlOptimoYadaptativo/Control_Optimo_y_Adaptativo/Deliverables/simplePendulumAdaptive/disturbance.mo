within simplePendulumAdaptive;

model disturbance
  parameter Real A_noise = 5 "Sinusoidal disturbance amplitude [N]";
  parameter Real f_noise = 1.0 "Disturbance frequency [Hz]";
  parameter Real sigma = 5 "Gaussian noise standard deviation [N]";
  
  Modelica.Blocks.Interfaces.RealOutput F_noise  annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  
  Modelica.Blocks.Noise.NormalNoise noise(samplePeriod = 0.01, mu = 0, sigma = sigma, startTime = 0);

 
equation

  F_noise = A_noise*sin(2*Modelica.Constants.pi*f_noise*time) + noise.y;

annotation(
    Icon(graphics = {
     Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern =FillPattern.Solid),
      // Output label: just inside the right edge
      Text(extent = {{40, 10}, {95, -10}},    textString = "F",      horizontalAlignment = TextAlignment.Right),
      // Instance name above the block (e.g. "lQRController1")
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
      
end disturbance;