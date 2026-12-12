%% visualization - 3D plots
figure('Position', [100, 300, 2000, 1000]); % [left, bottom, width, height]
colormap(jet); 

load sim_ancillary_info_Poisson.mat; % Poisson -------------------------------------------
subplot(2,5,1); hold on;
surf(k_val, z_val, loss,'EdgeColor','none','FaceAlpha',0.8);

subplot(2,5,6); hold on;
surf(k_val, z_val, zz_mi*log(2),'EdgeColor','none','FaceAlpha',0.8);


load sim_ancillary_info_Poisson_fixed_FI.mat; 
subplot(2,5,1); hold on;
plot3(k_val, z_val(:,2), loss(2,:)', '-w','LineWidth',1.5);
xlim([0 10]);
ylim([0 10]);
zlim([0 40]);
xlabel('\kappa');
ylabel('\xi');
zlabel('$\mathcal{I}_\textrm{loss}$', 'Interpreter', 'latex');
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
set(gca, 'FontSize', 14);
view(-30, 55);

subplot(2,5,6); hold on;
plot3(k_val, z_val(:,2), zz_mi(2,:)'*log(2)+0.002, '-w','LineWidth',1.5);
xlim([0 10]);
ylim([0 10]);
zlim([0 0.5]);
zticks([0,0.5]);
xlabel('\kappa');
ylabel('\xi');
zlabel('MIe');
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
set(gca, 'FontSize', 14);
view(-30, 55);

load sim_ancillary_info_Gaussian.mat; % Gaussian -------------------------------------------
subplot(2,5,2); hold on;
surf(k_val, z_val, loss,'EdgeColor','none','FaceAlpha',0.8);

subplot(2,5,7); hold on;
surf(k_val, z_val, zz_mi*log(2),'EdgeColor','none','FaceAlpha',0.8);


load sim_ancillary_info_Gaussian_fixed_FI.mat; 
subplot(2,5,2); hold on;
plot3(k_val, z_val(:,2), loss(2,:)', '-w','LineWidth',1.5);
xlim([0 10]);
ylim([0 10]);
zlim([0 40]);
xlabel('\kappa');
ylabel('\xi');
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
set(gca, 'FontSize', 14);
view(-30, 55);

subplot(2,5,7); hold on;
plot3(k_val, z_val(:,2), zz_mi(2,:)'*log(2)+0.002, '-w','LineWidth',1.5);
xlim([0 10]);
ylim([0 10]);
zlim([0 0.5]);
zticks([0,0.5]);
xlabel('\kappa');
ylabel('\xi');
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
set(gca, 'FontSize', 14);
view(-30, 55);


load sim_ancillary_info_mPoisson.mat; % gain-modulated Poisson -------------------------------------------
for i = 1:numel(scale_val)
    subplot(2,5,2+i); hold on;
    surf(k_val, z_val, squeeze(loss(i,:,:)),'EdgeColor','none','FaceAlpha',0.8);

    subplot(2,5,7+i); hold on;
    surf(k_val, z_val, squeeze(zz_mi(i,:,:))*log(2),'EdgeColor','none','FaceAlpha',0.8);
end

load sim_ancillary_info_mPoisson_fixed_FI.mat; 
for i = 1:numel(scale_val)
    subplot(2,5,2+i); hold on;
    plot3(k_val, z_val, loss(i,:)', '-w','LineWidth',1.5);
    xlim([0 10]);
    ylim([0 10]);
    zlim([0 40]);
    xlabel('\kappa');
    ylabel('\xi');
    set(gca, 'XScale', 'log');
    set(gca, 'YScale', 'log');
    set(gca, 'FontSize', 14);
    view(-30, 55);

    subplot(2,5,7+i); hold on;
    plot3(k_val, z_val, zz_mi(i,:)'*log(2)+0.002, '-w','LineWidth',1.5);
    xlim([0 10]);    
    ylim([0 10]);
    zlim([0 0.5]);
    zticks([0,0.5]);
    xlabel('\kappa','FontSize',18);
    ylabel('\xi','FontSize',18);
    set(gca, 'XScale', 'log');
    set(gca, 'YScale', 'log');
    set(gca, 'FontSize', 14);

    view(-30, 55);
end


