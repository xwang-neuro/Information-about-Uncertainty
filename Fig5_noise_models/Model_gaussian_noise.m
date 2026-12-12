function varargout = Model_gaussian_noise(k, z, bb, nBins)
% MODEL_GAUSSIAN_NOISE  Simulate a population code with flat Gaussian noise.
%
% Usage
% -----
%   p_err = Model_gaussian_noise(k, z, bb)
%   [loss, a_loss, MI] = Model_gaussian_noise(k, z, bb)
%   [loss, a_loss, MI, p_err] = Model_gaussian_noise(k, z, bb)
%
% Inputs
% ------
%   k     : von Mises tuning-curve concentration (kappa)
%   z     : population gain
%   bb    : log10(number of Monte Carlo samples); may be scalar or vector
%   nBins : legacy optional input retained for compatibility (currently unused)
%
% Outputs
% -------
%   With one output:
%       p_err  : marginal error distribution after recentering likelihoods
%                at their maximum-likelihood estimates
%
%   With three or four outputs:
%       loss   : Fisher-information loss
%       a_loss : asymptotic Fisher-information loss
%       MI     : ancillary information / MIe (bits)
%       p_err  : marginal error distribution (optional fourth output)
%
% Notes
% -----
%   The one-output behavior is retained for compatibility with plotting
%   scripts, whereas the three-output behavior is used by simulation scripts.

if nargin<4 | isempty(nBins), nBins = 25; end

%% Population and estimate grids
M = 200;
nxhat = 201;

mu = circspace(M)';
xhat = circspace(nxhat);
centerLoc = find(xhat == 0, 1);

%% Von Mises tuning curves
normConst = z / (M * besseli(0, k));
f = normConst * exp(k * cos(mu));
D = normConst * exp(k * cos(mu - xhat));

meanRate = mean(f);

%% Preallocate outputs
nBB = numel(bb);

loss = nan(1, nBB);
a_loss = nan(1, nBB);
MI = nan(1, nBB);
p_err = nan(nxhat, nBB);

dx = 2*pi / nxhat;

%% Monte Carlo simulation
for i = 1:nBB

    reps = round(10.^bb(i));

    % Flat Gaussian population noise
    r = f + randn(M, reps) * sqrt(z / M);

    % Log likelihood and maximum-likelihood estimate
    LL = (D' * r) / meanRate;
    [~, ix] = max(LL, [], 1);

    % Observed Fisher information evaluated at the true stimulus (0)
    ddLL = circgradient(circgradient(LL, xhat), xhat);
    OI = -alignarray(ddLL', repmat(centerLoc, [1 reps]));

    a_loss(i) = var(OI) / mean(OI);

    % Convert log likelihoods to normalized likelihoods.
    % Subtracting the column-wise maximum prevents overflow in exp(LL)
    % without changing the normalized likelihood.
    LL_shifted = LL - max(LL, [], 1);
    L = exp(LL_shifted);
    L = L ./ sum(L, 1) / (2*pi) * nxhat;

    L = laplace_smoothing(L, nxhat, reps);
    logL = log(L);

    % Mean entropy of individual likelihood functions (bits)
    H_L = -sum(L .* logL, 1) / log(2) * dx;
    H_L_mean = mean(H_L);

    % Recenter each likelihood at its maximum-likelihood estimate
    L_c = zeros(size(L), 'like', L);
    for ir = 1:reps
        L_c(:, ir) = circshift(L(:, ir), centerLoc - ix(ir));
    end

    % Marginal error distribution
    expL = mean(L_c, 2);
    expL = expL ./ sum(expL) / (2*pi) * nxhat;
    p_err(:, i) = expL;

    % Entropy of the marginal error distribution (bits)
    H_expL = -sum(expL .* log(expL)) / log(2) * dx;

    % Fisher-information loss and ancillary information
    loss(i) = F_fun(expL, xhat) - mean(F_fun(L_c, xhat));
    MI(i) = H_expL - H_L_mean;
end

%% Output convention
switch nargout
    case 0
        return
    case 1
        varargout{1} = p_err;
    case 2
        varargout{1} = loss;
        varargout{2} = a_loss;
    case 3
        varargout{1} = loss;
        varargout{2} = a_loss;
        varargout{3} = MI;
    case 4
        varargout{1} = loss;
        varargout{2} = a_loss;
        varargout{3} = MI;
        varargout{4} = p_err;
    otherwise
        error('Model_gaussian_noise supports at most four outputs.');
end

end
