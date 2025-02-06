function Ans=Keel_Quality(Y_MAX,H,B,Density)%龙骨质量
keel_Z=@(y)B.*y.^2;%z下限
f2=@(y,z)Density+y.*0+z.*0;%被积函数
Ans=integral2(f2,-Y_MAX,Y_MAX,keel_Z,H);
end