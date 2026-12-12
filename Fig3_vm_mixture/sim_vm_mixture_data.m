%% simulate information loss (mixture of VM)

clear;
reps = 1e5;
nxhat = 201;
x = circspace(nxhat);
x_J = linspace(0, 20, 1000);

x_range = 2 * pi;

J_val = [1, 2, 4]; % mean precision 
scale = 0.5:0.5:20;
nscale = numel(scale);
nJ = numel(J_val);
repetitions = 100;

% Preallocate output arrays
MI = nan(nscale, nJ);
curvature = nan(nscale, nJ);
p_err = nan(nscale, nxhat, nJ);
scale_val = repmat(scale(:), 1, nJ);

k_J = logspace(log10(0.1), log10(30), 1000); % kappa
J_1 = k_J;  % J = kappa

for k = 1:nJ
    J = J_val(k);

    MI_k = nan(nscale, 1);
    curvature_k = nan(nscale, 1);
    p_err_k = nan(nscale, nxhat);
    loss_k = nan(nscale, 1);

    for i = 1:nscale
        MI_temp = nan(repetitions, 1);
        curvature_temp = nan(repetitions, 1);
        loss_temp = nan(repetitions, 1);

        for ireps = 1:repetitions
            % Sample J values
            J_variable = gamrnd(J / scale(i), scale(i), [1, reps]);  

            % Compute von Mises PDFs for each sampled J
            vm_pdfs = arrayfun(@(kappa) vonmisespdf(x, 0, kappa)', J_variable, 'UniformOutput', false); % J = kappa
            L = cell2mat(vm_pdfs);

            % Average error distribution
            p_err_temp = mean(L, 2);

            % Entropy calculations
            H_err = -sum(p_err_temp .* log(p_err_temp)) / log(2) * x_range / nxhat;
            H_L = -sum(L .* log(L)) / log(2) * x_range / nxhat;

            % Store results for this repetition
            MI_temp(ireps) = H_err - mean(H_L);
            curvature_temp(ireps) = var(J_variable) / (mean(J_variable)^2);

            loss_temp(ireps) = F_fun(p_err_temp,x)-mean(F_fun(L,x));
        end

        % Store results for this scale value
        MI_k(i) = mean(MI_temp);
        curvature_k(i) = mean(curvature_temp);
        loss_k(i) = mean(loss_temp);
    end

    % Store results for this J
    MI(:, k) = MI_k;
    curvature(:, k) = curvature_k;
    p_err(:, :, k) = p_err_k;
    loss(:, k) = loss_k;

    fprintf('Done with J_val(%d) = %.2f\n', k, J);
end

a_loss = J_val.*curvature;
alpha = J_val./repmat(scale,3,1)';

save('sim_data_vm_mixture.mat', ...
    'scale', 'J_val', ...
    'MI', 'loss', 'a_loss', 'curvature', ...
    'reps', 'repetitions', 'nxhat');


