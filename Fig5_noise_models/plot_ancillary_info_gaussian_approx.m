%% visualization
load sim_ancillary_info_gaussian_approx.mat;

figure('Position', [100, 300, 1500, 600]); % [left, bottom, width, height]

subplot(2,4,1); hold on;
plot(loss_poiss(:,2), MI_poiss(:,2)*log(2), '-k');
plot(loss(:,2), MI(:,2)*log(2), '-g'); 
set(gca, 'XScale', 'log');   
set(gca, 'YScale', 'log');  
xlim([0 2]);
ylim([0 0.4]);
xlabel('$\mathcal{I}_\textrm{loss}$','Interpreter','latex');
ylabel('MIe (nats)');

subplot(2,4,2); hold on;
plot(a_loss_poiss(:,2), MI_poiss(:,2)*log(2), '-k');
plot(a_loss(:,2), MI(:,2)*log(2), '-g'); 
set(gca, 'XScale', 'log');   
set(gca, 'YScale', 'log');  
xlim([0 8]);
ylim([0 0.4]);
xlabel('$\mathcal{I}_\textrm{loss}^\infty$','Interpreter','latex');
ylabel('MIe (nats)');


subplot(2,4,3); hold on;
plot(k_val, loss(:,2), '-g');
plot(k_val, loss_poiss(:,2), '-k');
plot(k_val, a_loss(:,2), '-g');
plot(k_val, a_loss_poiss(:,2), '-k');
yline(2,'-k');
xlim([0 10]);
ylim([0 20]);
yticks([0,1,2,10,20]);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlabel('\kappa');
ylabel('Ancillary information');


subplot(2,4,7); hold on;
plot(k_val, MI(:,2)*log(2), '-g');
plot(k_val, MI_poiss(:,2)*log(2), '-k');
xlim([0.5 10]);
ylim([0 0.4]);
yticks([0,0.1,0.2,0.3,0.4]);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlabel('\kappa');
ylabel('Ancillary information');

subplot(2,4,4); hold on;
plot(z_val(:,2), loss(:,2), '-g');
plot(z_val(:,2), loss_poiss(:,2), '-k');
plot(z_val(:,2), a_loss(:,2), '-g');
plot(z_val(:,2), a_loss_poiss(:,2), '-k');
yline(2,'-k');
xlim([0 20]);
ylim([0 20]);
yticks([0,1,2,10,20]);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlabel('\xi');
ylabel('Ancillary information');

subplot(2,4,8); hold on;
plot(z_val(:,2), MI(:,2)*log(2), '-g');
plot(z_val(:,2), MI_poiss(:,2)*log(2), '-k');
xlim([0 20]);
ylim([0 0.4]);
yticks(0:0.1:0.4);
xticks([0,1,10]);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');

xlabel('\xi');
ylabel('Ancillary information');