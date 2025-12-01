function [y, e, w] = predictive_lms_filter(x, M, mu)
    % 基于预测的LMS滤波器（无期望信号，使用历史数据预测）
    % 输入参数:
    %   x      - 输入列向量 (含噪声的信号)
    %   M      - 滤波器阶数（使用前M个样本预测下一个样本）
    %   mu     - 学习率 (0 < mu < 2)
    % 输出参数:
    %   y      - 预测输出（估计的信号）
    %   e      - 误差信号（对消后的噪声或残差）
    %   w      - 最终的滤波器系数
    
    N = length(x);
    
    % 初始化
    w = zeros(M, 1);      % 滤波器系数
    y = zeros(N, 1);      % 预测输出
    e = zeros(N, 1);      % 误差信号（对消结果）
    
    % 进行预测性LMS滤波
    for n = M+1:N
        % 提取历史数据作为输入（前M个样本）
        x_history = x(n-1:-1:n-M);
        
        % 预测当前样本
        y(n) = w' * x_history;
        
        % 计算误差（实际值与预测值的差）
        e(n) = x(n) - y(n);
        
        % 更新滤波器系数
        w = w + 2 * mu * e(n) * x_history;
    end
    
    % 前M个样本无法预测，直接赋值
    y(1:M) = x(1:M);
    e(1:M) = 0;
end
    