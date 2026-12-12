%% Fixed expected FI, varied curvature, compare location at true value and MLE
%%% varied scale parameter for modualted Poisson model with shared gain
%%% across neurons
clear;

mJ = 2; % Expected FI
reps = 1e5;

repetitions = 100;  

n_k = 20;
k_val = logspace(log10(0.5), log10(20), n_k)';
J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
z_val = repmat(mJ, [n_k 1])./J1;

scale_val = [0, 0.2, 0.5, 1];

curvature_analytic = repmat((k_val.*besseli(2,k_val)./besseli(1,k_val) + ...
    1)./mJ, [1 numel(scale_val)]) + scale_val;

MI = nan(n_k, numel(scale_val)); 
loss = nan(n_k, numel(scale_val));
a_loss = nan(n_k, numel(scale_val));

simTimer = tic;
fprintf('[%s] Starting simulation: Gain-modulated Poisson model ... \n', datestr(now, 'HH:MM:SS'));

% Standard Poisson ---------------------------------------------------
iscale = 1; % scale = 0

for ik = 1: n_k      
    loss_tmp = nan(repetitions,1);
    a_loss_tmp = nan(repetitions,1);
    MI_tmp = nan(repetitions,1);

    for irep = 1:repetitions
    [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
        Model_poiss_noise(k_val(ik), z_val(ik), log10(reps));    
    end
    
    loss(ik, iscale) = mean(loss_tmp, 'omitnan');
    a_loss(ik, iscale) = mean(a_loss_tmp, 'omitnan');
    MI(ik, iscale) = mean(MI_tmp, 'omitnan');

    fprintf('Scale = %.2f: %d/%d runs completed (%.0f%%) \n', ...
        scale_val(iscale), ik, n_k, 100 * ik / n_k);
end

% Gain-modulated Poisson ------------------------------------------------------
for iscale = 2:numel(scale_val)   
    for ik = 1: n_k        
        loss_tmp = nan(repetitions,1);
        a_loss_tmp = nan(repetitions,1);
        MI_tmp = nan(repetitions,1);

        for irep = 1:repetitions
        [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
            Model_poiss_gamma_noise(k_val(ik), z_val(ik), scale_val(iscale), log10(reps)); 
        end

        loss(ik, iscale) = mean(loss_tmp, 'omitnan');
        a_loss(ik, iscale) = mean(a_loss_tmp, 'omitnan');
        MI(ik, iscale) = mean(MI_tmp, 'omitnan');

        fprintf('Scale = %.2f: %d/%d runs completed (%.0f%%) \n', ...
            scale_val(iscale), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_varied_scale.mat mJ k_val z_val scale_val curvature_analytic MI loss a_loss;


