function [y, e, w] = lms_slice(x, M, mu, L)
    % 分段LMS滤波器 (基于预测的LMS，分段处理)
    % 输入参数:
    %   x      - 输入列向量 (含噪声的信号)
    %   M      - 滤波器阶数（使用前M个样本预测下一个样本）
    %   mu     - 学习率 (0 < mu < 2)
    %   L      - 分段长度 (每个片段的长度，必须 > M)
    % 输出参数:
    %   y      - 预测输出（估计的信号，与x同长度）
    %   e      - 误差信号（对消后的噪声或残差，与x同长度）
    %   w      - 最终的滤波器系数（最后一个片段的系数）
    
    N = length(x);
    
    % 检查分段长度是否有效
    if L <= M
        error('分段长度L必须大于滤波器阶数M');
    end
    
    % 初始化输出
    y = zeros(N, 1);
    e = zeros(N, 1);
    
    % 分段处理 (直接通过索引计算)
    start = 1;
    while start <= N
        % 计算当前片段的结束索引（不超过N）
        end_idx = min(start + L - 1, N);
        seg_len = end_idx - start + 1;
        
        % 提取当前片段
        x_seg = x(start:end_idx);
        
        % 初始化当前片段的系数
        w_seg = zeros(M, 1);
        y_seg = zeros(seg_len, 1);
        e_seg = zeros(seg_len, 1);
        
        % 仅当片段长度 > M 时进行LMS预测，防止最后部分长度不够
        if seg_len > M
            % 处理片段内部
            for n = M+1:seg_len
                % 提取历史数据 (前M个样本)
                x_history = x_seg(n-1:-1:n-M);
                
                % 预测当前样本
                y_seg(n) = w_seg' * x_history;
                
                % 计算误差
                e_seg(n) = x_seg(n) - y_seg(n);
                
                % 更新滤波器系数
                w_seg = w_seg + 2 * mu * e_seg(n) * x_history;
            end
        end
        
        % 前M个点无法预测 (处理片段开头)
        y_seg(1:min(M, seg_len)) = x_seg(1:min(M, seg_len));
        e_seg(1:min(M, seg_len)) = 0;
        
        % 将当前片段结果拼接到完整信号
        y(start:end_idx) = y_seg;
        e(start:end_idx) = e_seg;
        
        % 更新最终系数 (保留最后一个片段的系数)
        w = w_seg;
        
        % 移动到下一段
        start = end_idx + 1;
    end
end