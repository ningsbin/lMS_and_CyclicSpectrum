close all;clear all;clc;
addpath("subpro\");

%% load信号
fs = 20e6;
ws = load('.\mat\5_7.mat').data';
n = length(ws)/fs;
t = (0:n-1)'/fs;
% figure;
% subplot(211);plot(t, xs);title('原始信号');
% subplot(212);plot(t, ws);title('加噪信号');
L=800;
M = 16;           % 滤波器阶数
mu = 0.007;        % LMS学习率
[ws,t]=fft_with_tick(ws,fs);
% nfft = 256;             % FFT长度
% nperseg = 128;          % 每段长度
% noverlap = nperseg-32;         % 重叠样本数
% [ws,F,T] = stft(ws,fs,'Window',kaiser(nperseg,5),...
%                     'OverlapLength',noverlap,'FFTLength',nfft,...
%                     'Centered',false);
xn = ws;

% rho_max = max(eig(ws*ws.'));   % 输入信号相关矩阵的最大特征值
% mu = (1/rho_max) ;    % 收敛因子 0 < mu < 1/rho

% 应用预测性滤波
[yn,en,w] = predictive_lms_filter(xn,M,mu);
% [yn, en] = lms_slice(xn, M, mu,L);

figure;
ax1 = subplot(211);
plot(t,xn);grid on;ylabel('幅值');xlabel('时间');
ylim([-1.5 1.5]);title('LMS滤波器输入信号');

ax2 = subplot(212);
plot(t,yn);grid on;ylabel('幅值');xlabel('时间');title('LMS滤波器输出信号');
ylim([-1.5 1.5]);linkaxes([ax1, ax2],'xy');

figure;plot(t,en);grid on;title('误差');

plot_stft(xn,fs);
plot_stft(yn,fs);
plot_stft(en,fs);