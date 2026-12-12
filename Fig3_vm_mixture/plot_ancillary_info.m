%% visualization plot ancillary information
clear;
load sim_data_vm_mixture.mat;

figure('Position', [100, 300, 800, 230]); % [left, bottom, width, height] 

subplot(1,3,1); hold on;
plot(scale, a_loss, '--'); % asymptotic Fisher information loss
plot(scale, loss, '-'); % Fisher information loss
xlabel('scale (s)');
ylabel('Information loss');
ylim([0 20]);
yticks(0:5:20);


subplot(1,3,2); hold on;
plotColorLine(a_loss(:,1), MI(:,1)*log(2), a_loss(:,1), 'parula');
plotColorLine(a_loss(:,2), MI(:,2)*log(2), a_loss(:,2), 'parula');
plotColorLine(a_loss(:,3), MI(:,3)*log(2), a_loss(:,3), 'parula');

xlabel('$\mathcal{I}_{\textrm{loss}}^\infty$', 'Interpreter', 'latex');
ylabel('MIe (nats)');

ylim([0 0.4]); 
set(gca, 'XScale', 'log');    % for logarithmic x-axis
xticks([0, 1, 5, 10, 20]);
yticks(0:0.1:0.4);


subplot(1,3,3); hold on;
plotColorLine(loss(:,1), MI(:,1)*log(2), loss(:,1), 'parula');
plotColorLine(loss(:,2), MI(:,2)*log(2), loss(:,2), 'parula');
plotColorLine(loss(:,3), MI(:,3)*log(2), loss(:,3), 'parula');

xlabel('$\mathcal{I}_{\textrm{loss}}$', 'Interpreter', 'latex');
ylabel('MIe (nats)');

ylim([0 0.4]); 
set(gca, 'XScale', 'log');    % for logarithmic x-axis
xticks([0, 0.1, 0.5, 1, 2]);
yticks(0:0.1:0.4);