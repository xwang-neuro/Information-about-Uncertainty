%% Poisson and Gaussian (variance-stabilizing transformation)
clear;

M = 200; nxhat = 201; 
mu = circspace(M)';
xhat = circspace(nxhat);

reps = 1e5;
J_val = 2;

k_val = 1;
J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
z_val = J_val./J1;

% Poisson
perr_poiss = Model_poiss_noise(k_val, z_val, log10(reps));

% Gaussian
% parameters transformation for Gaussian
zz = 4*z_val.*besseli(0,k_val/2).^2./besseli(0,k_val);
kk = k_val/2;

perr_gauss = Model_gaussian_noise(kk, zz, log10(reps));


% gain-modulated Poisson
scale_val = [0.2 0.5 1];
for i = 1:numel(scale_val)
    perr_mpoiss(:,i) = Model_poiss_gamma_noise(k_val, z_val, scale_val(i), log10(reps));
end

%% visualization
figure('Position', [100, 300, 800, 500]); % [left, bottom, width, height]
subplot(2,2,1);
hold on;
plot(xhat, perr_poiss, '-k');
plot(xhat, perr_gauss, '-g');

legend({'Poisson','Gaussian'});

xlim([-3.5 3.5]);
ylim([0 0.6]);
xticks([-pi, 0, pi]);
xticklabels({'-\pi','0', '\pi'});
ylabel('Probability');

subplot(2,2,2);
hold on;
plot(xhat, perr_gauss - perr_poiss, '-g');

xlim([-3.5 3.5]);
xticks([-pi, 0, pi]);
xticklabels({'-\pi','0', '\pi'});
ylabel('$\Delta$Probability', 'Interpreter', 'latex');


subplot(2,2,3);
hold on;
plot(xhat, perr_poiss, '-k');

h = plot(xhat, perr_mpoiss, 'LineWidth', 1.5);

blueColors = [
    0.05 0.20 0.55
    0.25 0.55 0.90
    0.65 0.82 1.00
];

for i = 1:3
    h(i).Color = blueColors(i,:);
end

legend({'Poisson','scale=0.2', 'scale = 0.5', 'scale = 1'});

xlim([-3.5 3.5]);
ylim([0 0.6]);
xticks([-pi, 0, pi]);
xticklabels({'-\pi','0', '\pi'});
ylabel('Probability');

subplot(2,2,4);
hold on;
h = plot(xhat, perr_mpoiss - perr_poiss);

blueColors = [
    0.05 0.20 0.55
    0.25 0.55 0.90
    0.65 0.82 1.00
];

for i = 1:3
    h(i).Color = blueColors(i,:);
end

legend({'scale=0.2', 'scale = 0.5', 'scale = 1'});

xlim([-3.5 3.5]);
xticks([-pi, 0, pi]);
xticklabels({'-\pi','0', '\pi'});
ylabel('$\Delta$Probability', 'Interpreter', 'latex');

