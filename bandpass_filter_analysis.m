clear all;
close all;
clc;

%% 带通无源滤波器
% 注意：实验数据中最后两列顺序可能需要调整，这里按频率递增排序
f_passive = [0.2, 0.5, 1.5, 1.94, 5, 10, 14, 15.5, 30, 50]; % kHz
Vi_passive = [4, 4, 4, 4, 4, 4, 4, 4, 4, 4]; % V
Vo_passive = [0.52, 1.16, 2.48, 2.82, 3.32, 3.10, 2.88, 2.82, 2.00, 1.36]; % V

% 计算增益（幅频响应）
Av_passive = Vo_passive ./ Vi_passive;
Av_dB_passive = 20 * log10(Av_passive);

%% 带通有源滤波器
f_active = [0.5, 1.5, 2, 3.55, 10, 15, 16.5, 30, 50, 75]; % kHz
Vi_active = [4, 4, 4, 4, 4, 4, 4, 4, 4, 4]; % V
Vo_active = [0.60, 1.62, 2.02, 2.82, 3.24, 2.88, 2.82, 2.00, 1.32, 0.96]; % V

% 计算增益（幅频响应）
Av_active = Vo_active ./ Vi_active;
Av_dB_active = 20 * log10(Av_active);

%% 绘制幅频特性曲线
figure('Position', [100, 100, 800, 600]);

% 生成密集的频率点用于拟合曲线
f_fit_passive = logspace(log10(min(f_passive)), log10(max(f_passive)), 500);
f_fit_active = logspace(log10(min(f_active)), log10(max(f_active)), 500);

% 使用样条插值进行曲线拟合
Av_dB_fit_passive = interp1(f_passive, Av_dB_passive, f_fit_passive, 'pchip');
Av_dB_fit_active = interp1(f_active, Av_dB_active, f_fit_active, 'pchip');

% 绘制拟合曲线
semilogx(f_fit_passive, Av_dB_fit_passive, 'b-', 'LineWidth', 2);
hold on;
semilogx(f_fit_active, Av_dB_fit_active, 'r-', 'LineWidth', 2);

% 叠加实验数据点
semilogx(f_passive, Av_dB_passive, 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');
semilogx(f_active, Av_dB_active, 'rs', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

% 绘制-3dB线和截止频率线
yline(-3, '--k', 'LineWidth', 1, 'Label', '-3dB');

% 无源带通截止频率
xline(1.94, '--b', 'LineWidth', 1, 'Label', '1.94kHz', 'LabelVerticalAlignment', 'bottom');
xline(15.5, '--b', 'LineWidth', 1, 'Label', '15.5kHz', 'LabelVerticalAlignment', 'bottom');

% 有源带通截止频率
xline(3.55, '--r', 'LineWidth', 1, 'Label', '3.55kHz', 'LabelVerticalAlignment', 'bottom');
xline(16.5, '--r', 'LineWidth', 1, 'Label', '16.5kHz', 'LabelVerticalAlignment', 'bottom');

grid on;
xlabel('频率 (kHz)');
ylabel('增益 (dB)');
title('带通滤波器幅频特性曲线');
legend('无源带通拟合曲线', '有源带通拟合曲线', '无源带通实验数据', '有源带通实验数据', 'Location', 'best');
ylim([-20, 5]);

%% 截止频率分析
fprintf('=== 带通滤波器截止频率分析 ===\n');
fprintf('无源带通滤波器截止频率: fL = %.2f kHz, fH = %.2f kHz\n', 1.94, 15.5);
fprintf('有源带通滤波器截止频率: fL = %.2f kHz, fH = %.2f kHz\n', 3.55, 16.5);
fprintf('带宽 (无源): %.2f kHz\n', 15.5 - 1.94);
fprintf('带宽 (有源): %.2f kHz\n', 16.5 - 3.55);

%% 通带特性分析
fprintf('\n=== 通带特性 ===\n');
fprintf('无源带通最大增益: %.2f dB\n', max(Av_dB_passive));
fprintf('有源带通最大增益: %.2f dB\n', max(Av_dB_active));

%% 保存图像
saveas(gcf, 'bandpass_filter.png');
fprintf('\n图像已保存为 bandpass_filter.png\n');
