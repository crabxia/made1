A=20;
B=3.8;
H=0.11;
Density=0.1458;%密度
Y_MAX=sqrt(H./B);%y轴上的最大值
Y4=0;%4号骨y轴坐标
Y5=Y_MAX./4;%5号肋骨y轴坐表
Y6=Y_MAX.*2./4;%6号肋骨y轴坐标
Y7=Y_MAX.*3./4;%7号肋骨y轴坐标
Y=[-Y7 -Y6 -Y5 Y4 Y5 Y6 Y7];
X=[];
Ans=[];
for m=0:0.01:1.3
    Z_center_gravity=Rib_Center_Gravity_Z(A,B,Y,H,Density);%求出七块肋骨的重心在z 轴的坐标返回数组
    M=Rib_Quality(A,B,Y,H,Density);%求出七块肋骨重量返回数组
    Z_center_gravity(end+1)=Keel_Center_Gravity(Y_MAX,H,B,Density);%求出龙骨面板的重心
    M(end+1)=Keel_Quality(Y_MAX,H,B,Density);%求出龙骨面板的质量
    Z_center_gravity(end+1)=0.3075;%桅杆的重心
    M(end+1)=0.1045;%桅杆的质量
    Z_center_gravity(end+1)=0.04;%重物的重心
    M(end+1)=m;%重物的质量
    COM=Boat_Center_Gravity(Z_center_gravity,M);%船的重心
    X(end+1)=m;
    Ans(end+1)=COM;
end
title('重物质量与重心的关系图');
xlabel('重量kg');
ylabel('重心的z 轴m');
hold on
plot(X,Ans);