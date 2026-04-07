%% 定义
clear,clc,close all;
omega=10;
kx=3;
ky=1;
Tmax=10;
Nt=10000;
Zmax=20;
Nz=1000;

t=linspace(0,Tmax,Nt);
z=linspace(0,Zmax,Nz);
[Z, T] = meshgrid(z, t);
idxObser=floor(Nz/2);

phix=0;
phiy=0;
Ax=1;
Ax=Ax*exp(1i*phix);
Ay=1;
Ay=Ay*exp(1i*phiy);

Ex=Ax*exp(1i*kx*Z).*exp(-1i*omega*T);
Ey=Ay*exp(1i*ky*Z).*exp(-1i*omega*T);

%% 偏振椭圆
figure;
plot(real(Ex(:,idxObser)),real(Ey(:,1)));
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('偏振椭圆，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

figure;
plot(real(Ex(:,idxObser)),real(Ey(:,idxObser)));
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('偏振椭圆，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

figure;
plot(real(Ex(:,Nz)),real(Ey(:,Nz)));
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('偏振椭圆，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

%% 固定t=0绘制莉萨如图形
figure;
plot3(z,real(Ex(1,:)),real(Ey(1,:)));
xlabel('z')
ylabel('E_x');
zlabel('E_y');
title(sprintf('旋光，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

%% 绘制固定平面的电磁波向量
figure;
h_vec=plot(real(Ex(1,idxObser)),real(Ey(1,idxObser)),'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('偏振动画，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

%% 绘制电磁波分量
figure('Position', [100 100 900 600]);
% 初始帧：红色为 Ex（在 y 方向），蓝色为 Ey（在 z 方向）
h_Ex = plot3(z, real(Ex(1,:)), zeros(size(z)), 'r-', 'LineWidth', 1.5);
hold on;
h_Ey = plot3(z, zeros(size(z)), real(Ey(1,:)), 'b-', 'LineWidth', 1.5);
xlabel('传播方向 z');
ylabel('E_x (红色曲线)');
zlabel('E_y (蓝色曲线)');
title(sprintf('电磁波传播动画，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi));
legend('E_x (在 z-Ex 平面)', 'E_y (在 z-Ey 平面)');
grid on;

%% 动画循环
for n = 1:Nt
    % 更新 Ex 曲线：YData = Ex 实部, ZData = 0
    set(h_Ex, 'YData', real(Ex(n,:)), 'ZData', zeros(size(z)));
    % 更新 Ey 曲线：YData = 0, ZData = Ey 实部
    set(h_Ey, 'YData', zeros(size(z)), 'ZData', real(Ey(n,:)));
    % 更新向量
    set(h_vec, 'XData', real(Ex(n,idxObser)), 'YData', real(Ey(n,idxObser)));
    drawnow;
    pause(0.0001);
end