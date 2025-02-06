function Ans=Boat_COM(A,B,H,Density)%船重心
Y_MAX=sqrt(H./B);%y轴上的最大
Y4=0;%4号肋骨y轴坐标
Y5=Y_MAX./4;%5号肋骨y轴坐标
Y6=Y_MAX.*2./4;%6号肋骨y轴坐标
Y7=Y_MAX.*3./4;%7号肋骨y轴坐标
Y=[-Y7 -Y6 -Y5 Y4 Y5 Y6 Y7];
Z_center_gravity=Rib_Center_Gravity_Z(A,B,Y,H,Density);%求出五块肋骨的重心在z轴的坐标 返回数组
M=Rib_Quality(A,B,Y,H,Density);%求出五块肋骨重量返回数组
Z_center_gravity(end+1)=Keel_Center_Gravity(Y_MAX,H,B,Density);%求出龙骨面板的重心
M(end+1)=Keel_Quality(Y_MAX,H,B,Density);%求出龙骨面板的质
Z_center_gravity(end+1)=0.31;%桅杆的重心
M(end+1)=0.1045;%桅杆的质量
Z_center_gravity(end+1)=0.04;%重物的重心
M(end+1)=0.9289;%重物的质量
Ans=Boat_Center_Gravity(Z_center_gravity,M);%船的重心
end