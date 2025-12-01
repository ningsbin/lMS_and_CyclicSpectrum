function f = PSK(m, fc, SNR, N, fs)
    fb = 100; 
    fc = fc * fb / fs; % 计算实际载频
    T = 1; % 符号速率
    tb = 1 / fb;
    t = 0:tb:T-tb;
    c = sqrt(2/T) * exp(1j * 2 * pi * fc * t); % 载波信号
    msg_PSK = randi(m, 1, N);
    msgmod_PSK = pskmod(msg_PSK-1, m).';
    x = msgmod_PSK * c;
    f = reshape(x.', 1, length(msgmod_PSK) * length(c));
end