Density=0.1458;%面密度
HEIGHT=[];%这是一份求高和复原力矩的代码
R_T=[];
for H=0:0.005:0.12
    for A=20
        for B=3.8
            
            Y_MAX=sqrt(H./B);
            
            X_MAX=sqrt(H./A);
            
            M=Boat_Quality(A,B,H,Density);
            %求出质量
            center_gravity=Boat_COM(A,B,H,Density);
            %求出重心
            c=Waterline_135(A,B,H,X_MAX,M,135);
            if c==-5
                continue;
            end
            
            cob=COB(A,B,H,X_MAX,c,135);
           
            com=[ 0 0 center_gravity];
            
            RT=Recovery_Torque(com,cob,135,9.8,M);
            HEIGHT(end+1)=H;
            R_T(end+1)=RT;
        end
    end
end
title('高与复原力矩的关系图');
xlabel('高m');
ylabel('复原力矩N-m');
hold on
plot(HEIGHT,R_T);
