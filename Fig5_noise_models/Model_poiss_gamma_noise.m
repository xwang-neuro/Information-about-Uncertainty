function varargout = Model_poiss_gamma_noise(k, z, scale, bb, nBins)
% MODEL_POISS_GAMMA_NOISE
% Simulate a modulated-Poisson population code with Gamma shared gain.
%
% Usage
% -----
%   p_err = Model_poiss_gamma_noise(k, z, scale, bb)
%   [loss, a_loss, MI] = Model_poiss_gamma_noise(k, z, scale, bb)
%   [loss, a_loss, MI, p_err] = Model_poiss_gamma_noise(k, z, scale, bb)
%
% Inputs
% ------
%   k     : von Mises tuning-curve concentration (kappa)
%   z     : population gain
%   scale : scale parameter of the Gamma-distributed shared gain.
%           The gain has shape = 1/scale and scale = scale, so E[gain] = 1.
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

if nargin<5 | isempty(nBins), nBins = 25; end

if scale <= 0
    error('scale must be strictly positive for the gain-modulated model.');
end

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

logD = log(D');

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

    % Gamma-distributed shared gain:
    % shape = 1/scale, scale = scale, hence mean gain = 1.
    lambda = gamrnd(1 / scale, scale, [1, reps]);

    % Conditional Poisson population responses
    r = poissrnd(f .* lambda);

    % Log likelihood and maximum-likelihood estimate
    LL = logD * r;
    ix = randmax(LL);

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
        error('Model_poiss_gamma_noise supports at most four outputs.');
end

end
