Density=0.1458;%面密度
RT=[];
Angle=[];
for H=0.11
    for A=20
        for B=3.8
            
            Y_MAX=sqrt(H./B);
            
            X_MAX=sqrt(H./A);
            
            M=Boat_Quality(A,B,H,Density);
            %求出重心
            center_gravity=Boat_COM(A,B,H,Density);
           
            Water_density=1000;
            waterline=Waterline(A,B,H,Water_density,M);
            
            for angle=1:1:180
                disp(["角度：",num2str(angle)]);
                
                c=Waterline_135(A,B,H,X_MAX,M,angle);
                if c==-5
                    continue;
                end
               
                cob=COB(A,B,H,X_MAX,c,angle);
                
                com=[0 0 center_gravity];

                RT(end+1)=Recovery_Torque(com,cob,angle,9.8,M);

                Angle(end+1)=angle;
                
                
            end
        end
    end
end
title('翻转角度与复原力矩的关系');
xlabel('翻转角度°');
ylabel('复原力矩N-m');
grid on;
hold on;
plot(Angle,-RT);
hold on;