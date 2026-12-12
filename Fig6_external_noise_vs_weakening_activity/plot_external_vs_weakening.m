%%  Load data and construct matched circular s.d. grid
load external_noise.mat;
circ_sd_ext = circ_sd;
sigma_square_ext = sigma_square_val;

load weakening_activity.mat;
circ_sd_weaken = circ_sd;
z_weaken = z_val;

circ_sd_common = linspace(max(min(circ_sd_ext), min(circ_sd_weaken)), ...
                          min(max(circ_sd_ext), max(circ_sd_weaken)), 50);

sigma_square_interp = interp1(circ_sd_ext, sigma_square_ext, ...
                              circ_sd_common, 'linear', 'extrap');

z_val_interp = interp1(circ_sd_weaken, z_weaken, ...
                       circ_sd_common, 'linear', 'extrap');

%  Select 5 matched circular s.d. values

circ_sd_idx = 5:5:25;                    % selected indices in circ_sd_common
circ_sd_sel = circ_sd_common(circ_sd_idx);

sigma_square_sel = sigma_square_interp(circ_sd_idx);
z_val_sel = z_val_interp(circ_sd_idx);

nSel = numel(circ_sd_idx);

%  Define color gradients
%  Left to right: gradually lighter

base_blue  = [0.00 0.20 0.90];
base_green = [0.00 0.55 0.20];

light_factor = linspace(0, 0.70, nSel)';

blue_colors  = base_blue  + (1 - base_blue)  .* light_factor;
green_colors = base_green + (1 - base_green) .* light_factor;



%%  Plot marginal error distributions with matched circ s.d.
M = 200;
nxhat = 201;

mu = circspace(M)';
xhat = circspace(nxhat);
dx = xhat(2) - xhat(1);

reps = 1e5;

figure('Position', [100, 300, 1000, 500]); % [left, bottom, width, height]

% ------------------------------------------------------------
%  Row 1: external noise
% ------------------------------------------------------------

k = 2;
z = 5;

for i = 1:nSel

    subplot(2,5,i); hold on;

    % Von Mises tuning curve, mean normalized to z/M
    fun = @(X) z/M * exp(k * cos(X)) / besseli(0,k);

    f = fun(mu);
    D = fun(mu - xhat);

    % Poisson response
    r = poissrnd(repmat(f, 1, reps));

    LL = log(D') * r;

    L = exp(LL);
    L = L ./ sum(L);
    L = L / (2*pi) * nxhat;

    % Add external noise by circular convolution
    sigma_square = sigma_square_sel(i);
    g = normpdf(xhat, 0, sqrt(sigma_square));

    for j = 1:reps
        L(:,j) = circconv(L(:,j)', g) * dx;
    end

    L = laplace_smoothing(L, nxhat, reps);

    LL = log(L);

    ix = randmax(LL);
    centerLoc = find(xhat == 0);

    L_c = nan(size(L));

    for ir = 1:reps
        temp = circshift(L(:,ir), centerLoc - ix(ir));
        L_c(:,ir) = temp;
    end

    expL = mean(L_c, 2);
    expL = expL ./ sum(expL) / (2*pi) * nxhat;

    plot(xhat, expL, ...
        'Color', blue_colors(i,:), ...
        'LineWidth', 1.5);

    ylim([0 1]);
    xlim([-pi pi]);
    xticks([-pi 0 pi]);
    xticklabels({'-\pi','0','\pi'});

    title(sprintf('circ s.d. = %.2f, (%.2f)', ...
        circ_sd_sel(i), cstd(xhat, expL)));

    box off;
end


% ------------------------------------------------------------
%  Row 2: weakening activity
% ------------------------------------------------------------

k = 2;

for i = 1:nSel

    subplot(2,5,5+i); hold on;

    z = z_val_sel(i);

    % Von Mises tuning curve, mean normalized to z/M
    fun = @(X) z/M * exp(k * cos(X)) / besseli(0,k);

    f = fun(mu);
    D = fun(mu - xhat);

    % Poisson response
    r = poissrnd(repmat(f, 1, reps));

    LL = log(D') * r;

    ix = randmax(LL);
    centerLoc = find(xhat == 0);

    L = exp(LL);
    L = L ./ sum(L);
    L = L / (2*pi) * nxhat;

    L = laplace_smoothing(L, nxhat, reps);

    LL = log(L);

    L_c = nan(size(L));

    for ir = 1:reps
        temp = circshift(L(:,ir), centerLoc - ix(ir));
        L_c(:,ir) = temp;
    end

    expL = mean(L_c, 2);
    expL = expL ./ sum(expL) / (2*pi) * nxhat;

    plot(xhat, expL, ...
        'Color', green_colors(i,:), ...
        'LineWidth', 1.5);

    ylim([0 1]);
    xlim([-pi pi]);
    xticks([-pi 0 pi]);
    xticklabels({'-\pi','0','\pi'});

    title(sprintf('circ s.d. = %.2f, (%.2f)', ...
        circ_sd_sel(i), cstd(xhat, expL)));

    box off;
end


%%  Summary plots of ancillary information with corresponding open-circle markers
figure('Position', [1100, 300, 1000, 500]); % [left, bottom, width, height]

% ------------------------------------------------------------
%  External noise 
% ------------------------------------------------------------

load external_noise.mat;

circ_sd_ext = circ_sd;
sigma_square_ext = sigma_square_val;

mJ_ext = mJ;
loss_ext = loss;
MI_ext = MI * log(2);

a_loss_ext = a_loss;

% Interpolate summary variables at selected circular s.d.
mJ_ext_sel = interp1(circ_sd_ext, mJ_ext, ...
                     circ_sd_sel, 'linear', 'extrap');

loss_ext_sel = interp1(circ_sd_ext, loss_ext, ...
                       circ_sd_sel, 'linear', 'extrap');

MI_ext_sel = interp1(circ_sd_ext, MI_ext, ...
                     circ_sd_sel, 'linear', 'extrap');

a_loss_ext_sel = interp1(circ_sd_ext, a_loss_ext, ...
                         circ_sd_sel, 'linear', 'extrap');


% panel 1: sigma_E^2 -> circular s.d.
subplot(2,5,1); hold on;

plot(sigma_square_ext, circ_sd_ext, '-', ...
    'Color', base_blue, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(sigma_square_sel(i), circ_sd_sel(i), 'o', ...
        'Color', blue_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

ylim([0 2]);
xlim([0 2]);
xlabel('\sigma_E^2');
ylabel('Circular s.d.');
box off;


% panel 2: circular s.d. -> expected FI
subplot(2,5,2); hold on;

plot(circ_sd_ext, mJ_ext, '-', ...
    'Color', base_blue, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(circ_sd_sel(i), mJ_ext_sel(i), 'o', ...
        'Color', blue_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

xlabel('Circular s.d.');
ylabel('Expected FI');
box off;


% panel 3: circular s.d. -> loss of FI
subplot(2,5,3); hold on;

plot(circ_sd_ext, loss_ext, '-', ...
    'Color', base_blue, ...
    'LineWidth', 1.5);

plot(circ_sd_ext, a_loss_ext, '--', 'Color', base_blue,  ...
    'LineWidth', 1.2);

for i = 1:nSel
    plot(circ_sd_sel(i), loss_ext_sel(i), 'o', ...
        'Color', blue_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

xlabel('Circular s.d.');
ylabel('Loss of FI');
box off;


% panel 4: circular s.d. -> MI
subplot(2,5,4); hold on;

plot(circ_sd_ext, MI_ext, '-', ...
    'Color', base_blue, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(circ_sd_sel(i), MI_ext_sel(i), 'o', ...
        'Color', blue_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

xlabel('Circular s.d.');
ylabel('MIe (nats)');
box off;


% panel 5: loss of FI -> MI
subplot(2,5,5); hold on;

plot(loss_ext, MI_ext, '-', ...
    'Color', base_blue, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(loss_ext_sel(i), MI_ext_sel(i), 'o', ...
        'Color', blue_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

xlabel('$\mathcal{I}_\textrm{loss}$', 'Interpreter', 'latex');
ylabel('MIe (nats)');
box off;


% ------------------------------------------------------------
%  Weakening activity summary
% ------------------------------------------------------------

load weakening_activity.mat;

circ_sd_weak = circ_sd;
z_weak = z_val;

mJ_weak = mJ;
loss_weak = loss;
MI_weak = MI * log(2);

a_loss_weak = a_loss;

% Interpolate summary variables at selected circular s.d.
mJ_weak_sel = interp1(circ_sd_weak, mJ_weak, ...
                      circ_sd_sel, 'linear', 'extrap');

loss_weak_sel = interp1(circ_sd_weak, loss_weak, ...
                        circ_sd_sel, 'linear', 'extrap');

MI_weak_sel = interp1(circ_sd_weak, MI_weak, ...
                      circ_sd_sel, 'linear', 'extrap');

a_loss_weak_sel = interp1(circ_sd_weak, a_loss_weak, ...
                          circ_sd_sel, 'linear', 'extrap');


% panel 6: xi -> circular s.d.
subplot(2,5,6); hold on;

plot(z_weak, circ_sd_weak, '-', ...
    'Color', base_green, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(z_val_sel(i), circ_sd_sel(i), 'o', ...
        'Color', green_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

xlabel('\xi');
ylabel('Circular s.d.');
ylim([0 2]);
xlim([0 5]);
xticks(0:5);
box off;


% panel 2: circular s.d. -> expected FI
subplot(2,5,2); hold on;

plot(circ_sd_weak, mJ_weak, '-', ...
    'Color', base_green, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(circ_sd_sel(i), mJ_weak_sel(i), 'o', ...
        'Color', green_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

ylim([0 8]);
xlim([0 1.5]);
set(gca, 'XScale', 'log');
xlabel('Circular s.d.');
ylabel('Expected FI');
box off;


% panel 3: circular s.d. -> loss of FI
subplot(2,5,3); hold on;

plot(circ_sd_weak, loss_weak, '-', ...
    'Color', base_green, ...
    'LineWidth', 1.5);


plot(circ_sd_weak, a_loss_weak, '--','Color', base_green, ...
    'LineWidth', 1.2);

for i = 1:nSel
    plot(circ_sd_sel(i), loss_weak_sel(i), 'o', ...
        'Color', green_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

set(gca, 'XScale', 'log');
xlabel('Circular s.d.');
ylabel('Loss of FI');
xlim([0 1.5]);
box off;


% panel 4: circular s.d. -> MI
subplot(2,5,4); hold on;

plot(circ_sd_weak, MI_weak, '-', ...
    'Color', base_green, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(circ_sd_sel(i), MI_weak_sel(i), 'o', ...
        'Color', green_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

set(gca, 'XScale', 'log');
xlabel('Circular s.d.');
ylabel('MIe (nats)');
ylim([0 0.3]);
xlim([0 1.5]);
box off;


% panel 5: loss of FI -> MI
subplot(2,5,5); hold on;

plot(loss_weak, MI_weak, '-', ...
    'Color', base_green, ...
    'LineWidth', 1.5);

for i = 1:nSel
    plot(loss_weak_sel(i), MI_weak_sel(i), 'o', ...
        'Color', green_colors(i,:), ...
        'MarkerFaceColor', 'none', ...
        'MarkerSize', 7, ...
        'LineWidth', 1.5);
end

xlabel('$\mathcal{I}_\textrm{loss}$', 'Interpreter', 'latex');
ylabel('MIe (nats)');
ylim([0 0.3]);
box off;

% add titles
subplot(2,5,1);
title('External noise');

subplot(2,5,6);
title('Weakening activity');