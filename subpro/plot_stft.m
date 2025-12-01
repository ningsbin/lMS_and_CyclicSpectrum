function plot_stft(sig, fs)
    % STFT参数
    nfft = 256;             % FFT长度
    nperseg = 128;          % 每段长度
    noverlap = nperseg-32;         % 重叠样本数

    % 使用spectrogram函数计算STFT
%     [~,F,T,S] = spectrogram(sig,nperseg,noverlap,nfft,fs);
    [S,F,T] = stft(sig,fs,'Window',kaiser(nperseg,5),...
                    'OverlapLength',noverlap,'FFTLength',nfft,...
                    'Centered',false);

    % 绘制时频图
    figure;
    surf(T,F,abs(S),'EdgeColor','none');
    axis tight;
    view(0,90);
    xlabel('时间(s)');
    ylabel('频率(Hz)');
    title('STFT');
    colorbar;
end