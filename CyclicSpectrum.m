clc; clear; close all;
addpath("subpro\");
% 参数设置x
fs = 2e6;  

x = load('.\mat\5_7_com.mat').data;
% x = x(40000:45000);
n = length(x)/fs;
plot_stft(x,fs);                          
% % 参数设置
% N = 100;                               % 每行符号数/符号数
% L = 32;                                % L行并行运输
% M = 2;                                 % 多进制
% SNR = 10;                              % 单位dB
% fc = 125;                              % 载波频率
% fs = 2500;                             % 采样频率
% K = N * 50;
% T = 25;                                % 平滑点数，检测采样长度 K = T * 频率采样个数
% % 生成 PSK 信号
% x = PSK(M, fc, SNR, N, fs);
% 循环谱检测采样长度，必须小于等于信号序列长度
K = 2048;                        % FFT长度，决定频率分辨率 (整数)    2的整数倍幂
T = 20;                          % 平滑点数，检测采样长度 K = T * 频率采样个数  8-128
 
% 计算完整信号的循环谱
[alpha, f, S_full] = cyclic_spectrum(x, K, fs, T);
S_full = data_sym(alpha, f, S_full);   % f轴的负半轴对称,实信号双边对称

% 绘制完整信号的循环谱
figure;
mesh(f, alpha, abs(S_full));
title('完整信号的循环谱');
xlabel('f'); ylabel('\alpha'); zlabel('|S(f, \alpha)|');
grid on;