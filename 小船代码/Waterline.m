function Ans=Waterline(A,B,H,Water_density,M)%计算平吃水线高度
%二分法
low=0;%设置查找的底部
Accuracy=0.000001;
top=H-Accuracy;%设置查找的顶部
while low<=top
    high=(low+top)./2;
    Y_max=sqrt(high./B);
    X_max=@(y,x,z)sqrt((high-B.*y.^2)./A);
    X_min=@(y,x,z)-sqrt((high-B.*y.^2)./A);
    Z_min=@(y,x,z)A.*x.^2+B.*y.^2;
    f=@(y,x,z)1+x.*0+y.*0+z.*0;
    V=integral3(f,-Y_max,Y_max,X_min,X_max,Z_min,high);%排开水的体积
    F=V*Water_density;
    if(abs(M-F)<=0.001)%找到最后一个满足精度的结果
        Ans=high;
    end
    if(M<F)
        top=high-Accuracy;
    end
    if M>F
        low=high+Accuracy;
    end
end
end