function Ans=Boat_Quality(A,B,H,Density)%船质量
Y_MAX=sqrt(H./B);%y轴上的最大值
Y4=0;%4号骨y轴坐标
Y5=Y_MAX./4;%5号肋骨y轴坐表
Y6=Y_MAX.*2./4;%6号肋骨y轴坐标
Y7=Y_MAX.*3./4;%7号肋骨y轴坐标
Y=[-Y7 -Y6 -Y5 Y4 Y5 Y6 Y7];
M=Rib_Quality(A,B,Y,H,Density);%求出五块肋骨重量返回数组
M(end+1)=Keel_Quality(Y_MAX,H,B,Density);%求出龙骨面板的质量
M(end+1)=0.1070;%桅杆的质两
M(end+1)=0.9823;%重物的质量
Ans=sum(M);%船的质量
end