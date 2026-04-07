%% 参数定义
clear,clc,close all;
omega = 10;
k = 5;
Tmax = 10;
Nt = 1000;
Zmax = 20;
Nz = 1000;

t = linspace(0, Tmax, Nt);
z = linspace(0, Zmax, Nz);
[Z, T] = meshgrid(z, t);
idxObser = floor(Nz / 2);

phix = 1;
phiy = pi/2;
Ax = 1;
Ax = Ax * exp(1i * phix);
Ay = 1;
Ay = Ay * exp(1i * phiy);

Ex = Ax * exp(1i * k * Z) .* exp(-1i * omega * T);
Ey = Ay * exp(1i * k * Z) .* exp(-1i * omega * T);

%% 1. 偏振椭圆静态图 → 保存为 JPG
fig_static = figure;
plot(real(Ex(:, idxObser)), real(Ey(:, idxObser)));
xlim([-abs(Ax), abs(Ax)]);
ylim([-abs(Ay), abs(Ay)]);
xlabel('E_x');
ylabel('E_y');
title(sprintf('偏振椭圆，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi));
grid on;
saveas(fig_static, 'polarization_ellipse.jpg');

%% 2. 偏振动画图 → 保存为 MP4
fig_polar_anim = figure;
h_vec = plot(real(Ex(1, idxObser)), real(Ey(1, idxObser)), 'ko', ...
             'MarkerSize', 8, 'MarkerFaceColor', 'k');
xlim([-abs(Ax), abs(Ax)]);
ylim([-abs(Ay), abs(Ay)]);
xlabel('E_x');
ylabel('E_y');
title(sprintf('偏振动画，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi));
grid on;

%% 3. 电磁波传播动画图 → 保存为 MP4
fig_wave_anim = figure('Position', [100, 100, 900, 600]);
h_Ex = plot3(z, real(Ex(1, :)), zeros(size(z)), 'r-', 'LineWidth', 1.5);
hold on;
h_Ey = plot3(z, zeros(size(z)), real(Ey(1, :)), 'b-', 'LineWidth', 1.5);
xlabel('传播方向 z');
ylabel('E_x (红色曲线)');
zlabel('E_y (蓝色曲线)');
title(sprintf('电磁波传播动画，相位差ф_x - ф_y = %.2f π',(phix-phiy)/pi));
legend('E_x (在 z-Ex 平面)', 'E_y (在 z-Ey 平面)');
grid on;

%% 准备视频写入器
fps = 30;                       % 帧率（可根据需要调整）
v_polar = VideoWriter('polarization_animation.mp4', 'MPEG-4');
v_polar.FrameRate = fps;
open(v_polar);

v_wave = VideoWriter('wave_propagation.mp4', 'MPEG-4');
v_wave.FrameRate = fps;
open(v_wave);

%% 动画循环（同时更新两个图并录制视频）
for n = 1:Nt
    % 更新偏振动画图中的点
    set(h_vec, 'XData', real(Ex(n, idxObser)), ...
               'YData', real(Ey(n, idxObser)));
    
    % 更新电磁波传播图中的两条曲线
    set(h_Ex, 'YData', real(Ex(n, :)), 'ZData', zeros(size(z)));
    set(h_Ey, 'YData', zeros(size(z)), 'ZData', real(Ey(n, :)));
    
    % 强制刷新图形（确保帧内容最新）
    drawnow;
    
    % 捕获两个图形的当前帧并写入视频
    frame_polar = getframe(fig_polar_anim);
    writeVideo(v_polar, frame_polar);
    
    frame_wave = getframe(fig_wave_anim);
    writeVideo(v_wave, frame_wave);
    
    % 可选：短暂暂停，使实时显示不至于过快（不影响视频录制速度）
    pause(0.00);
end

%% 关闭视频文件
close(v_polar);
close(v_wave);

disp('视频和图片已保存完成。');