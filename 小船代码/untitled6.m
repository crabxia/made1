t=-0.3:0.01:0.3;
A=3.8;
B=20;
[x,y] =meshgrid(t);%%表示区域网格控制，目地是为了让x,y形成格点矩阵%%

z=A*x.^2+B*y.^2;
%surf(x,y,z,'FaceColor', [0.2 0.7 0.6]);
surf(x, y, z);
%alpha(0.7); 
%pcolor(X,Y,Z) ;
%设置三维曲面x轴，y轴，z轴，标题对应内容及三个坐标轴的取值范围%%
xlabel('x');
ylabel('y');
zlabel('Z');
title('The primary form of the ship');

axis([0 0.3 -0.3 0.35 0 0.11]);