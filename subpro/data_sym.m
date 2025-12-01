function [SNEW] = data_sym(alpha, f, S)
    N = length(alpha);
    M = length(f);
    mid = floor(M/2);
    S_FU = zeros(N, M);
    for i = 1:N
        S_FU(i, :) = fliplr(S(i, :));
    end
    SNEW = [S_FU(:, 1:mid) S(:, mid+1:end)];
    SNEW(:, mid) = 2 * S(:, mid);
end
