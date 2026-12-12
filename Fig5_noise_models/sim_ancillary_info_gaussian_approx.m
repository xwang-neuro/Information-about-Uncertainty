%% Gaussian-Poisson comparison
%%% match parameters in Poisson model - variance-stablizing transformation
%%% parameters matching for Poisson
%%% match the plot for VP model, E[J] = 0.5, 1, 2

clear;
J_val = [1, 2, 4]; % Expected FI
reps = 1e5;

repetitions = 100;   

n_k = 20;
k_val = logspace(log10(0.5), log10(10), n_k)';
J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
z_val = repmat(J_val, [n_k 1])./J1;

nxhat = 201;
x = circspace(nxhat);

MI = nan(n_k, numel(J_val)); % Gaussian
loss = nan(n_k, numel(J_val));
a_loss = nan(n_k, numel(J_val));

MI_poiss = nan(n_k, numel(J_val)); % Poisson
loss_poiss = nan(n_k, numel(J_val));
a_loss_poiss = nan(n_k, numel(J_val));

simTimer = tic;
fprintf('[%s] Starting simulation: Poisson model ... \n', datestr(now, 'HH:MM:SS'));

for iJ = 1:numel(J_val)
    for ik = 1:n_k
        % parameters transformation for Gaussian
        zz = 4*z_val(ik,iJ).*besseli(0,k_val(ik)/2).^2./besseli(0,k_val(ik));
        kk = k_val(ik)/2;

        loss_tmp = nan(repetitions,1);
        a_loss_tmp = nan(repetitions,1);
        MI_tmp = nan(repetitions,1);

        for ireps = 1:repetitions            
        [loss_tmp(ireps), a_loss_tmp(ireps), MI_tmp(ireps)] = ...
            Model_gaussian_noise(kk, zz, log10(reps));
        end
        loss(ik,iJ) = mean(loss_tmp, 'omitnan');
        a_loss(ik,iJ) = mean(a_loss_tmp, 'omitnan');
        MI(ik,iJ) = mean(MI_tmp, 'omitnan');

        fprintf('Expected FI = %d: %d/%d runs completed (%.0f%%) \n', ...
            J_val(iJ), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

fprintf('[%s] Starting simulation: Gaussian model ... \n', datestr(now, 'HH:MM:SS'));

for iJ = 1:numel(J_val)
    for ik = 1:n_k
        loss_tmp = nan(repetitions,1);
        a_loss_tmp = nan(repetitions,1);
        MI_tmp = nan(repetitions,1);

        for ireps = 1:repetitions
        [loss_tmp(ireps), a_loss_tmp(ireps), MI_tmp(ireps)] = ...
            Model_poiss_noise(k_val(ik), z_val(ik,iJ), log10(reps));
        end
        loss_poiss(ik,iJ) = mean(loss_tmp, 'omitnan');
        a_loss_poiss(ik,iJ) = mean(a_loss_tmp, 'omitnan');
        MI_poiss(ik,iJ) = mean(MI_tmp, 'omitnan');

        fprintf('Expected FI = %d: %d/%d runs completed (%.0f%%) \n', ...
            J_val(iJ), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_gaussian_approx.mat k_val z_val J_val MI MI_poiss loss a_loss loss_poiss a_loss_poiss;
