%% 定义
clear,clc,close all;
omega=10;
kx=3;
ky=1;
Tmax=10*pi/omega;
Zmax=20;%传播距离

Zmax=2*pi/(kx-ky);

phix=0;
phiy=0;
Ax=1;
Ax=Ax*exp(1i*phix);
Ay=1;
Ay=Ay*exp(1i*phiy);

Ex=Ax;%初始电场
Ey=Ay;

alpha1=45;%第一个偏振片和X的夹角
alpha2=90;%第二个偏振片和X的夹角
alpha1=alpha1/180*pi;
alpha2=alpha2/180*pi;

fprintf('sin(α_1)=%.2f, cos(α_1)=%.2f\n',sin(alpha1),cos(alpha1));
fprintf('sin(α_2)=%.2f, cos(α_2)=%.2f\n',sin(alpha2),cos(alpha2));

figure;
plot(real(Ex),real(Ey),'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('通过偏振片之前的和向量，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

fprintf('初始强度(T=0时的瞬时光强)I = %.2f\n',(abs(Ex)^2+abs(Ey)^2));

%透过偏振片，偏振片会把电场强度乘以cos(α),对于Y来说就是cos(π/2-α)=sin(α)
Ex=Ex*cos(alpha1);
Ey=Ey*sin(alpha1);
fprintf('通过偏振片后传播前的强度I = %.2f\n',(abs(Ex)^2+abs(Ey)^2));

figure;
plot(real(Ex),real(Ey),'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('通过偏振片后传播前的和向量，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi));

Ex=Ex*exp(1i*kx*Zmax);
Ey=Ey*exp(1i*ky*Zmax);
fprintf('传播后的强度I = %.2f\n',abs(Ex)^2+abs(Ey)^2);

figure;
plot(real(Ex),real(Ey),'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('传播后通过偏振片前的和向量，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))

%透过第二块偏振片
Ex=Ex*cos(alpha2);
Ey=Ey*sin(alpha2);
fprintf('透过两块偏振片后的强度I = %.2f\n',abs(Ex)^2+abs(Ey)^2);

figure;
plot(real(Ex),real(Ey),'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k');
xlim([-abs(Ax),abs(Ax)])
ylim([-abs(Ay),abs(Ay)])
xlabel('E_x');
ylabel('E_y');
title(sprintf('透过两块偏振片的和向量，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi))