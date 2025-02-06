function Ans=Rib_Quality(A,B,Y,H,Density)%肋骨质量
X=sqrt((H-B.*Y.^2)./A);%x上半部分
Ans=zeros(1,7,'double');
for i=1:7
    f2=@(x,z)Density+x.*0+z.*0;%被积函数
    Z_min=@(x)A.*x.^2+B.*Y(i).^2;%z轴最小值
    Ans(i)=integral2(f2,-X(i),X(i),Z_min,H);%对肋骨积分
end
end