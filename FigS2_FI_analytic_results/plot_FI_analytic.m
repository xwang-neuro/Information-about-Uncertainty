close all; clear;
clc;

set(0, 'DefaultFigureColor', 'w');
set(0, 'DefaultLineLineWidth', 1);

%% All noise models
levels = [0.1, 1, 10, 100];   

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Poisson %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
n_k = 200;
n_z = 250;

k_val = logspace(log10(0.1), log10(10), n_k)'; % k
z_val = logspace(log10(0.1), log10(15), n_z)'; % z

J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
J_exp = z_val * J1'; 
J_var1 = k_val.*besseli(1,k_val)./besseli(0,k_val).*(k_val.*besseli(2,k_val)./besseli(1,k_val)+1);
J_var = z_val * J_var1';
a_loss = repmat(k_val.*besseli(2,k_val)./besseli(1,k_val)+1,1,n_z)';

% Fixed Expected FI
J_val = [0.1, 1, 10];
z_val_fix = J_val./J1;

J_exp_fix = z_val_fix .*J1;
J_var_fix = z_val_fix.*J_var1;
a_loss_fix = repmat(k_val.*besseli(2,k_val)./besseli(1,k_val)+1,1,numel(J_val))';

fig = figure('Position', [100, 300, 1200, 1000]); % [left, bottom, width, height];
set(groot, ...
    'DefaultAxesFontSize',10, ...
    'DefaultAxesLabelFontSize',1.5, ...
    'DefaultTextFontSize',3, ...
    'DefaultLineLineWidth',1.2);

colormap(jet);

clf;
subplot(3,3,1); hold on;
surf(k_val, z_val, log10(J_exp),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(J_exp_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([-4 3]);
clim([-1 3]);
zticks([-2 0 2]);
zticklabels({'0.01','1','100'});
xlabel('\kappa');
ylabel('\xi');
zlabel('$\mathcal{I}$', 'Interpreter', 'latex');
view(-30, 20);

subplot(3,3,4); hold on;
surf(k_val, z_val, log10(J_var),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(J_var_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([-4 4]);
clim([-1 3]);
zticks([-2 0 2]);
zticklabels({'0.01','1','100'});
xlabel('\kappa');
ylabel('\xi');
zlabel('$\mathrm{Var}[J]$', 'Interpreter', 'latex');
view(-30, 20);

subplot(3,3,7); hold on;
surf(k_val, z_val, log10(a_loss),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(a_loss_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([0 1.5]);
clim([0 1.5]);
zticks([0 1]);
zticklabels({'1','10'});
xlabel('\kappa');
ylabel('\xi');
zlabel('$\mathcal{I}_\mathrm{loss}^\infty$', 'Interpreter', 'latex');

view(-30, 20);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Gaussian %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear;
levels = [0.1, 1, 10];   

n_k = 200;
n_z = 250;

k_val = logspace(log10(0.1), log10(10), n_k)'; % k
z_val = logspace(log10(0.1), log10(15), n_z)'; % z

J1 = k_val.*besseli(1,2*k_val)./(2*besseli(0,k_val).^2);
J_exp = z_val * J1'; 
J_var1 = k_val.*besseli(1,2*k_val)./(2*besseli(0,k_val).^2).*(3/2*k_val.*besseli(2,2*k_val)./besseli(1,2*k_val)+1);
J_var = z_val * J_var1';
a_loss = repmat((3/2*k_val.*besseli(2,2*k_val)./besseli(1,2*k_val)+1),1,n_z)';

% Fixed Expected FI
J_val = [0.1, 1, 10];
logspace(log10(0.2), log10(100), 10);
z_val_fix = J_val./J1;

J_exp_fix = z_val_fix .*J1;
J_var_fix = z_val_fix.*J_var1;
a_loss_fix = repmat((3/2*k_val.*besseli(2,2*k_val)./besseli(1,2*k_val)+1),1,numel(J_val))';

subplot(3,3,2); hold on;
surf(k_val, z_val, log10(J_exp),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(J_exp_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([-4 3]);
clim([-1 3]);
zticks([-2 0 2]);
zticklabels({'0.01','1','100'});
xlabel('\kappa');
ylabel('\xi');
view(-30, 20);

subplot(3,3,5); hold on;
surf(k_val, z_val, log10(J_var),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(J_var_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([-4 4]);
clim([-1 3]);
zticks([-2 0 2]);
zticklabels({'0.01','1','100'});
% colorbar;
xlabel('\kappa');
ylabel('\xi');
view(-30, 20);

subplot(3,3,8); hold on;
surf(k_val, z_val, log10(a_loss),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(a_loss_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([0 1.5]);
clim([0 1.5]);
zticks([0 1]);
zticklabels({'1','10'});
xlabel('\kappa');
ylabel('\xi');
view(-30, 20);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% gain-modulated Poisson %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear;
levels = [0.1, 1, 10];   % choose what you want

n_k = 200;
n_z = 250;

k_val = logspace(log10(0.1), log10(10), n_k)'; % k
z_val = logspace(log10(0.1), log10(15), n_z)'; % z
scale = 0.2;

J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
J_exp = z_val * J1'; 
J_var1 = k_val.*besseli(1,k_val)./besseli(0,k_val).*(k_val.*besseli(2,k_val)./besseli(1,k_val)+1);
J_var = z_val * J_var1' + scale.*J_exp;
a_loss = repmat(k_val.*besseli(2,k_val)./besseli(1,k_val)+1,1,n_z)' + scale.*J_exp;


% Fixed Expected FI
J_val = [0.1, 1, 10];
z_val_fix = J_val./J1;

J_exp_fix = z_val_fix .*J1;
J_var_fix = z_val_fix.*J_var1 + scale.*J_exp_fix;
a_loss_fix = repmat(k_val.*besseli(2,k_val)./besseli(1,k_val)+1,1,numel(J_val))' + scale.*J_exp_fix';

subplot(3,3,3); hold on;
surf(k_val, z_val, log10(J_exp),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(J_exp_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([-4 3]);
clim([-1 3]);
zticks([-2 0 2]);
zticklabels({'0.01','1','100'});
% colorbar;
xlabel('\kappa');
ylabel('\xi');
view(-30, 20);

subplot(3,3,6); hold on;
surf(k_val, z_val, log10(J_var),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(J_var_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([-4 4]);
clim([-1 3]);
zticks([-2 0 2]);
zticklabels({'0.01','1','100'});
% colorbar;
xlabel('\kappa');
ylabel('\xi');
view(-30, 20);

subplot(3,3,9); hold on;
surf(k_val, z_val, log10(a_loss),'EdgeColor','none','FaceAlpha',0.8);
plot3(k_val, z_val_fix, log10(a_loss_fix), '-k', 'LineWidth', 1);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlim([0.1 10]);
ylim([0.1 10]);
xlim([0.1 10]);
ylim([0.1 10]);
xticks([0.1 1 10]);
xticklabels({'0.1','1','10'});
yticks([0.1 1 10]);
yticklabels({'0.1','1','10'});

zlim([0 1.5]);
clim([0 1.5]);
zticks([0 1]);
zticklabels({'1','10'});
xlabel('\kappa');
ylabel('\xi');
view(-30, 20);




