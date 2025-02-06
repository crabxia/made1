function Ans=Rib_Center_Gravity_Z(A,B,Y,Z_UP,Density)%计算肋骨在Z轴方向上的重心
X=sqrt((Z_UP-B.*Y.^2)./A);%使用肋形状方程计算X坐标
M=Rib_Quality(A,B,Y,Z_UP,Density);%计算每根肋骨的质量
Ans=zeros(1,7,'double');
a=zeros(1,7,'double');
for i=1:7
    Z_min=@(x)A.*x.^2+B.*Y(i).^2;%定义Z的最小值函数Z_min
    f1=@(x,z)x.*0+Density.*z;%定义被积函数f1
    a(i)=integral2(f1,-X(i),X(i),Z_min,Z_UP);%使用integral2函数进行二重积分，得到积分结果存入a(i)
end
Ans=a./M; % 计算最终结果，除以M得到Z方向的重心位置
end