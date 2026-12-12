%% plot Observed FI pdf, gamma distributed

clear; clc;

set(0, 'DefaultFigureColor', 'w');
set(0, 'DefaultLineLineWidth', 1);

reps = 1e5;
nxhat = 201;
x = circspace(nxhat);
x_J = linspace(0, 20, 1000);

x_range = 2*pi;

J_val = [1, 2, 4]; % mean precision

scale = 0.5:0.5:10;
nscale = numel(scale);

MI = nan(nscale, numel(J_val));
curvature = nan(nscale, numel(J_val));
p_err = nan(nscale, nxhat, numel(J_val));
scale_val = nan(nscale, numel(J_val));


k_J = logspace(log10(0.1), log10(30), 1000);
J_1 = k_J.*besseli(1,k_J)./besseli(0,k_J);

figure('Position', [100, 700, 1200, 230]); % [left, bottom, width, height]
for k = 1:numel(J_val)

    J = J_val(k);

    MI_k = nan(numel(scale), 1);
    curvature_k = nan(numel(scale), 1);
    p_err_k = nan(numel(scale), nxhat);

    cmap = parula(nscale); % Generate 'n' gradient colors
    subplot(1,3,k); hold on;
    for i = 1:numel(scale)
        J_pdf = gampdf(x_J, J/scale(i), scale(i));
        plot(x_J, J_pdf);
    end
    xlim([0 10]);
    ylim([0 1]);
    set(gca, 'ColorOrder', cmap, 'NextPlot', 'replacechildren');
    ylabel('Probability density');
    xlabel('Observed FI');
    title(['$\mathcal{I}$ = ',num2str(J_val(k))], 'Interpreter', 'latex');
end




