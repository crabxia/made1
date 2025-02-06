function Ans=Waterline_135(A,B,H,X_MAX,M,Angle)
K=tan(Angle./180.*pi);
C=[H+K.*X_MAX H-K.*X_MAX];
low=C(1);
Accuracy=0.000001;
high=C(2)-Accuracy;
Ans=-5;
while low<=high
    c=(low+high)./2;
    syms x
    t=zeros(1,2,'double');
    f=A.*x.^2-x.*K-c==0;
    T=double(solve(f));
    for i=1:2
        if isreal(T(i))
            t(i)=T(i);
        end
    end
    X=sort(t);
    %对区域1积分
    f=@(x,y,z)z.*0+1;X_min=X(2);
    X_max=X_MAX;
    Y_min=@(x,y,z)-sqrt((H-A.*x.^2)./B);
    Y_max=@(x,y,z)sqrt((H-A.*x.^2)./B);
    Z_min=@(x,y,z)A.*x.^2+B.*y.^2;
    Z_max=@(x,y,z)x.*0+H;
    a=integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
    %对区域二积分
    f=@(x,y,z)z.*0+1;
    X_max=X(2);
    X_min=(H-c)./K;
    Y_min=@(x,y,z)sqrt((x.*K+c-A.*x.^2)./B);
    Y_max=@(x,y,z)sqrt((H-A.*x.^2)./B);
    Z_min=@(x,y,z)A.*x.^2+B.*y.^2;
    Z_max=@(x,y,z)x.*0+H;
    a=a+2.*integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
    %对区域三积分
    f=@(x,y,z)z.*0+1;
    X_max=X(2);
    X_min=(H-c)./K;
    Y_min=@(x,y,z)-sqrt((x.*K+c-A.*x.^2)./B);
    Y_max=@(x,y,z)sqrt((x.*K+c-A.*x.^2)./B);
    Z_min=@(x,y,z)x.*K+c;
    Z_max=@(x,y,z)x.*0+H;
    a=a+integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
    F=a*1000;
    if(abs(M-F)<=0.001)
        Ans=c;
    end
    if M>F
        high=c-Accuracy;
    end
    if M<F
        low=c+Accuracy;
    end
end
if Ans==-5
    low=0;
    Accuracy=0.000001;
    high=C(1)-Accuracy;
    while low<=high
        c=(low+high)./2;
        syms x
        f=A.*x.^2-x.*K-c==0;
        T=double(solve(f));
        X=zeros(1,2,'double');
        for i=1:2
            if isreal(T(i))
                X(i)=T(i);
            end
        end
        X=sort(X);
        %对区域1积分
        f=@(x,y,z)z.*0+1;
        X_min=X(2);
        X_max=X_MAX;
        Y_min=@(x,y,z)-sqrt((H-A.*x.^2)./B);
        Y_max=@(x,y,z)sqrt((H-A.*x.^2)./B);
        Z_min=@(x,y,z)A.*x.^2+B.*y.^2;
        Z_max=@(x,y,z)x.*0+H;
        t=integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
        %对区域2积分
        f=@(x,y,z)z.*0+1;
        X_max=X(2);
        X_min=X(1);
        Y_min=@(x,y,z)sqrt((x.*K+c-A.*x.^2)./B);
        Y_max=@(x,y,z)sqrt((H-A.*x.^2)./B);
        Z_min=@(x,y,z)A.*x.^2+B.*y.^2;
        Z_max=@(x,y,z)x.*0+H;
        t=t+2.*integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
        %对区域3积分
        f=@(x,y,z)z.*0+1;
        X_max=X(2);
        X_min=X(1);
        Y_min=@(x,y,z)-sqrt((x.*K+c-A.*x.^2)./B);
        Y_max=@(x,y,z)sqrt((x.*K+c-A.*x.^2)./B);
        Z_min=@(x,y,z)x.*K+c;
        Z_max=@(x,y,z)x.*0+H;
        t=t+integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
        %对区域4积分
        f=@(x,y,z)z.*0+1;
        X_min=-X_MAX;
        X_max=X(1);
        Y_min=@(x,y,z)-sqrt((H-A.*x.^2)./B);
        Y_max=@(x,y,z)sqrt((H-A.*x.^2)./B);
        Z_min=@(x,y,z)A.*x.^2+B.*y.^2;
        Z_max=@(x,y,z)x.*0+H;
        t=t+integral3(f,X_min,X_max,Y_min,Y_max,Z_min,Z_max);
        F=t*1000;
        if(abs(M-F)<=0.1)
            Ans=c;
        end
        if M>F
            high=c-Accuracy;
        end
        if M<F
            low=c+Accuracy;
        end
    end
end
end
