WATERLINE=[];
QUALITY=[];
H=0.11;
A=20;
B=3.8;
%平吃水线----------------------------------------------------------------------------------------------
Water_density=1000;%水密度
for quality=0:0.01:1.3
    QUALITY(end+1)=quality;
    WATERLINE(end+1)=Waterline(A,B,H,Water_density,0.2294+quality);
end
title('重物质量与吃水线的关系图');
xlabel('重物质量kg');
ylabel('吃水线m');
hold on
plot(QUALITY,WATERLINE);