%% visualization
load sim_ancillary_info_varied_scale.mat;

figure('Position', [100, 300, 1500, 600]); % [left, bottom, width, height]

colors = [
    0.00 0.00 0.00
    0.05 0.20 0.55
    0.25 0.55 0.90
    0.65 0.82 1.00
];

subplot(2,4,1); hold on;
h = plot(loss, MI*log(2), '-', 'LineWidth', 1);

for i = 1:4
    h(i).Color = colors(i,:);
end

xlim([0 2]);
ylim([0 0.4]);
set(gca, 'XScale', 'log');   
set(gca, 'YScale', 'log');  
xlabel('$\mathcal{I}_\textrm{loss}$','Interpreter','latex');
ylabel('MIe (nats)');

legend({'Poisson','scale=0.2', 'scale = 0.5', 'scale = 1'});

subplot(2,4,2); hold on;
h = plot(a_loss, MI*log(2), '-'); 

for i = 1:4
    h(i).Color = colors(i,:);
end

set(gca, 'XScale', 'log');   
set(gca, 'YScale', 'log');  
xlim([0 8]);
ylim([0 0.4]);
xlabel('$\mathcal{I}_\textrm{loss}^\infty$','Interpreter','latex');
ylabel('MIe (nats)');


subplot(2,4,3); hold on;
h2 = plot(k_val, loss, '--','LineWidth', 1);
h3 = plot(k_val, a_loss, ':','LineWidth', 1);
yline(2,'-k');
for i = 1:4
    h2(i).Color = colors(i,:);
    h3(i).Color = colors(i,:);
end

xlim([0 10]);
ylim([0 20]);
yticks([0,1,2,10,20]);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
xlabel('\kappa');
ylabel('Ancillary information');


subplot(2,4,7); hold on;
% yyaxis right;
h1 = plot(k_val, MI*log(2), '-','LineWidth', 1);
ylim([0 0.4]);
xlim([0 10]);
yticks(0:0.1:0.4);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');
for i = 1:4
    h1(i).Color = colors(i,:);
end

xlabel('\kappa');
ylabel('Ancillary information');


subplot(2,4,4); hold on;
h2 = plot(z_val, loss, '--');
h3 = plot(z_val, a_loss, ':');
yline(2,'-k');
for i = 1:4
    h2(i).Color = colors(i,:);
    h3(i).Color = colors(i,:);
end
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');

xlim([0 20]);
ylim([0 20]);
yticks([0,1,2,10,20]);

xlabel('\xi');
ylabel('Ancillary information');

subplot(2,4,8); hold on;
h1 = plot(z_val, MI*log(2), '-','LineWidth', 1);
for i = 1:4
    h1(i).Color = colors(i,:);
end
xlim([0 20]);
ylim([0 0.4]);
yticks(0:0.1:0.4);
xticks([0,1,10]);
set(gca, 'XScale', 'log');
set(gca, 'YScale', 'log');

xlabel('\xi');
ylabel('Ancillary information');