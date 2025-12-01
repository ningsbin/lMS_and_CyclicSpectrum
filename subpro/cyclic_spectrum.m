function [alpha, f, S] = cyclic_spectrum(x, K, fs, T)
% CYCLIC_SPECTRUM 计算信号的循环谱密度(CSD)
% 输入参数:
%   x   - 输入信号向量 [1×N 或 N×1]
%   K   - FFT长度，决定频率分辨率 (整数)
%   fs  - 采样频率 (Hz)
%   T   - 频域平滑窗口长度，影响统计可靠性 (整数)
% 输出参数:
%   alpha - 循环频率向量 [1×M]，范围从-fs到fs (Hz)
%   f     - 频谱频率向量 [1×L]，以0频率为中心 (Hz)  
%   S     - 循环谱密度矩阵 [M×L]，S(i,j)表示在循环频率alpha(i)和
%           频谱频率f(j)处的谱密度值
% 算法说明:
%   使用频域平滑法计算循环谱密度，基于公式:
%   S(f,α) = E{X(f+α/2) · X*(f-α/2)}
%   其中X(f)是信号的傅里叶变换，E{}表示期望运算
%% 初始化参数生成   
    win = 'hamming'; % 平滑窗类型
    d_alpha = fs / K;  % 循环频率分辨率
    alpha = -fs:d_alpha:fs; % 循环频率范围[-fs, fs]
    a_len = length(alpha);
    f_len = floor(K/T-1)+1; % 频谱频率点数
%% 频率向量生成
    f = -(fs/2-d_alpha*floor(T/2)) + d_alpha*T*(0:1:f_len-1);
%% 核心计算
    S = zeros(a_len, f_len);
    i = 1; 
    X = fftshift(fft(x(1:K))); % 计算信号的FFT并中心化
    X = X';
    
    for alfa = alpha
        interval_f_N = round(abs(alfa) / d_alpha); % 计算频移间隔
        f_N = floor((K - interval_f_N - T) / T) + 1; % 可用频点数
        
        % 构造频域索引矩阵
        t = 1:T*f_N;
        t = reshape(t, T, f_N);
        
        % 提取频域数据对
        X1 = X(t);
        X2 = X(t+interval_f_N); 
        
        % 计算循环谱分量
        St0 = conj(X1) .* X2;      % 频域共轭乘积
        St = mean(St0, 1);         % 沿频率维平均（平滑）
        
        % 存储结果
        S(i, floor((f_len - f_N)/2) + (1:f_N)) = St / K;
        i = i + 1;   
    end
end

