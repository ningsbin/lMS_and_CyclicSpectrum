function [fft_res, fft_tick] = fft_with_tick(sig, fs)
    % sig复信号，fs采样率
    fft_res = fft(sig);
    fft_tick= 0: fs/length(fft_res): fs-fs/length(fft_res);
end
