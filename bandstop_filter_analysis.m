clear all;
close all;
clc;

%% 带阻无源滤波器
f_passive = [1, 2, 3, 4.04, 15, 20, 50, 76.4, 100, 200]; % kHz
Vi_passive = [4, 4, 4, 4, 4, 4, 4, 4, 4, 4]; % V
Vo_passive = [3.92, 3.60, 3.20, 2.82, 0.21, 0.39, 2.16, 2.82, 3.28, 3.52]; % V

% 按频率排序
[f_passive, idx] = sort(f_passive);
Vo_passive = Vo_passive(idx);
Vi_passive = Vi_passive(idx);

% 计算增益（幅频响应）
Av_passive = Vo_passive ./ Vi_passive;
Av_dB_passive = 20 * log10(Av_passive);

%% 带阻有源滤波器
f_active = [0.5, 3, 6, 6.5, 10, 25, 30, 37.9, 60, 70]; % kHz
Vi_active = [4, 4, 4, 4, 4, 4, 4, 4, 4, 4]; % V
Vo_active = [4.00, 3.68, 2.96, 2.82, 1.84, 1.76, 2.42, 2.82, 3.28, 3.44]; % V

% 计算增益（幅频响应）
Av_active = Vo_active ./ Vi_active;
Av_dB_active = 20 * log10(Av_active);

%% 绘制幅频特性曲线
figure('Position', [100, 100, 800, 600]);

% 生成密集的频率点用于拟合曲线
f_fit_passive = logspace(log10(min(f_passive)), log10(max(f_passive)), 500);
f_fit_active = logspace(log10(min(f_active)), log10(max(f_active)), 500);

% 使用样条插值进行曲线拟合
Av_fit_passive = interp1(f_passive, Av_passive, f_fit_passive, 'pchip');
Av_fit_active = interp1(f_active, Av_active, f_fit_active, 'pchip');

% 绘制拟合曲线
semilogx(f_fit_passive, Av_fit_passive, 'b-', 'LineWidth', 2);
hold on;
semilogx(f_fit_active, Av_fit_active, 'r-', 'LineWidth', 2);

% 叠加实验数据点
semilogx(f_passive, Av_passive, 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');
semilogx(f_active, Av_active, 'rs', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

% 绘制0.707线和截止频率线
yline(0.707, '--k', 'LineWidth', 1, 'Label', '0.707 (-3dB)');

% 无源带阻截止频率
xline(4.04, '--b', 'LineWidth', 1, 'Label', '4.04kHz', 'LabelVerticalAlignment', 'bottom');
xline(76.4, '--b', 'LineWidth', 1, 'Label', '76.4kHz', 'LabelVerticalAlignment', 'bottom');

% 有源带阻截止频率
xline(6.5, '--r', 'LineWidth', 1, 'Label', '6.5kHz', 'LabelVerticalAlignment', 'bottom');
xline(37.9, '--r', 'LineWidth', 1, 'Label', '37.9kHz', 'LabelVerticalAlignment', 'bottom');

grid on;
xlabel('频率 (kHz)');
ylabel('增益 |A_v|');
title('带阻滤波器幅频特性曲线');
legend('无源带阻拟合曲线', '有源带阻拟合曲线', '无源带阻实验数据', '有源带阻实验数据', 'Location', 'best');
ylim([0, 1.2]);

%% 截止频率分析
fprintf('=== 带阻滤波器截止频率分析 ===\n');
fprintf('无源带阻滤波器截止频率: fL = %.2f kHz, fH = %.2f kHz\n', 4.04, 76.4);
fprintf('有源带阻滤波器截止频率: fL = %.2f kHz, fH = %.2f kHz\n', 6.5, 37.9);
fprintf('阻带带宽 (无源): %.2f kHz\n', 76.4 - 4.04);
fprintf('阻带带宽 (有源): %.2f kHz\n', 37.9 - 6.5);

%% 阻带特性分析
fprintf('\n=== 阻带特性 ===\n');
fprintf('无源带阻最大衰减: %.2f dB\n', min(Av_dB_passive));
fprintf('有源带阻最大衰减: %.2f dB\n', min(Av_dB_active));

%% 保存图像
saveas(gcf, 'bandstop_filter.png');
fprintf('\n图像已保存为 bandstop_filter.png\n');
