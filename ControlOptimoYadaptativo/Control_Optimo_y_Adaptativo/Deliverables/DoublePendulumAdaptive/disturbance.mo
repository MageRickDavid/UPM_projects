within DoublePendulumAdaptive;

model disturbance

  parameter Real Aforce = 5;
  parameter Real freq = 0.5;
  parameter Real noiseStd = 5;
  
    Modelica.Blocks.Interfaces.RealOutput F_noise  annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  
  Modelica.Blocks.Sources.Sine sineForce(
    amplitude = Aforce,
    f = freq);

  Modelica.Blocks.Noise.NormalNoise noise(
    samplePeriod = 0.01,
    mu = 0,
    sigma = noiseStd);

equation
  F_noise = sineForce.y + noise.y;


annotation(
    Icon(graphics = {
     Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern =FillPattern.Solid),
      // Output label: just inside the right edge
      Text(extent = {{40, 10}, {95, -10}},    textString = "F",      horizontalAlignment = TextAlignment.Right),
      // Instance name above the block (e.g. "lQRController1")
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
      

end disturbance;