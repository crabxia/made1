function Ans = Recovery_Torque(COM,COB,Angle,g,M)
angle=(Angle-270)./180.*pi;
F = [g.*M.*cos(angle) 0 g.*M.*sin(angle)];
RT = cross(COB - COM,F);
Ans = RT(2);
end