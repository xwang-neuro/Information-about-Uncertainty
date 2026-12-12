function P_smooth = laplace_smoothing(P, nxhat, N)
    % LAPLACE_SMOOTHING Apply Laplace (+1) smoothing column-wise
    %   Input:
    %       X : m-by-n matrix (m outcomes, n distributions/columns)
    %   Output:
    %       P_smooth : m-by-n matrix of smoothed probabilities

    % Add one to every entry (Laplace smoothing)
    counts_smooth = P*N + 1;

    % Normalize each column to sum to 1
    col_sums = sum(counts_smooth, 1);        % 1-by-n row vector
    P_smooth = counts_smooth ./ col_sums /2/pi*nxhat;    
end
