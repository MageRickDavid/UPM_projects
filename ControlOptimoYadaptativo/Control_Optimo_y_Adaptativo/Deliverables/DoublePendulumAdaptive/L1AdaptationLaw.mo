within DoublePendulumAdaptive;

model L1AdaptationLaw 
  parameter Real Ts = 0.002;
  parameter Real gain[6] = {-0.0537398318, -13.58329108, 0.5299831809, 18.36301197, -0.0345238059, 3.751942513};

  Modelica.Blocks.Interfaces.RealInput yTilde  annotation(Placement(visible = true, iconTransformation(origin = {-110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Interfaces.RealOutput sigmaHat[6]  annotation(Placement(visible = true, iconTransformation(origin = {110, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));

  discrete Real sigmaD[6](each start = 0, each fixed = true);
equation
  when sample(0, Ts) then
    sigmaD = gain*yTilde;
  end when;
  sigmaHat = sigmaD;

annotation(
    Icon(graphics = {
      Rectangle(extent = {{-100, 100}, {100, -100}}, lineColor = {0, 0, 127}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid),
      Text(extent = {{-95, 10}, {-30, -10}}, textString = "yTilde", horizontalAlignment = TextAlignment.Left),
      Text(extent = {{20, 10}, {95, -10}}, textString = "sigmaHat", horizontalAlignment = TextAlignment.Right),
      Text(extent = {{-100, 140}, {100, 105}}, textString = "%name", textColor = {0, 0, 255})}));
end L1AdaptationLaw;
