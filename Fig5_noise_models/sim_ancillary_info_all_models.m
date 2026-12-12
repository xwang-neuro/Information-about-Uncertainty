%% Poisson
clear;

N_reps = 100;
bb = 5;
nBins = 25;

n_k = 20;
n_z = 25;
k_val = logspace(log10(0.5), log10(10), n_k)'; % k
z_val = logspace(log10(0.1), log10(15), n_z)'; % z

zz_mi = nan(n_z, n_k);  % MIe: JSD
loss = nan(n_z, n_k);   % I_loss: JFD
a_loss = nan(n_z, n_k); % asymptotic I_loss

simTimer = tic;
fprintf('[%s] Starting simulation: Poisson model ... \n', datestr(now, 'HH:MM:SS'));

for ik = 1:n_k
    for iz = 1:n_z
        kk = k_val(ik);
        zz = z_val(iz);
       
        loss_tmp = nan(N_reps,1);
        a_loss_tmp = nan(N_reps,1);
        MI_tmp = nan(N_reps,1);
    
        for irep = 1:N_reps         
        [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
            Model_poiss_noise(kk, zz, bb, nBins);
        end  
    
        loss(iz, ik)   = mean(loss_tmp,   'omitnan');
        a_loss(iz, ik) = mean(a_loss_tmp, 'omitnan');
        zz_mi(iz, ik)     = mean(MI_tmp,     'omitnan');
    end

    fprintf('%d/%d runs completed (%.0f%%) \n', ...
        ik, n_k, 100 * ik / n_k);
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_Poisson.mat z_val k_val zz_mi loss a_loss;

%% Poisson - fixed Expected FI
clear;

N_reps = 100;
bb = 5;
nBins = 25;

n_k = 20;

J_val = [1, 2, 4]; % mean Expected FI
k_val = logspace(log10(0.5), log10(10), n_k)'; % k
J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
z_val = repmat(J_val, [n_k 1])./J1;

zz_mi = nan(numel(J_val), n_k);  % JSD
loss = nan(numel(J_val), n_k);   % loss (JFD)
a_loss = nan(numel(J_val), n_k); % asymptotic loss

simTimer = tic;
fprintf('[%s] Starting simulation: Poisson model (Fixed Expected FI) ... \n', datestr(now, 'HH:MM:SS'));

for iJ = 1:numel(J_val)
    for ik = 1:n_k
        kk = k_val(ik);
        zz = z_val(ik, iJ); 
    
        loss_tmp = nan(N_reps,1);
        a_loss_tmp = nan(N_reps,1);
        MI_tmp = nan(N_reps,1);
    
        for irep = 1:N_reps         
        [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
            Model_poiss_noise(kk, zz, bb, nBins);
        end  
    
        loss(iJ, ik)   = mean(loss_tmp,   'omitnan');
        a_loss(iJ, ik) = mean(a_loss_tmp, 'omitnan');
        zz_mi(iJ, ik)  = mean(MI_tmp,     'omitnan');
        
        fprintf('Expected FI = %d: %d/%d runs completed (%.0f%%) \n', ...
            J_val(iJ), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_Poisson_fixed_FI.mat J_val z_val k_val zz_mi loss a_loss;


%% Gaussian
clear;

N_reps = 100;
bb = 5;
nBins = 25;

n_k = 20;
n_z = 25;
k_val = logspace(log10(0.5), log10(10), n_k)'; % k
z_val = logspace(log10(0.1), log10(15), n_z)'; % z

zz_mi = nan(n_z, n_k);  % JSD
loss = nan(n_z, n_k);   % loss (JFD)
a_loss = nan(n_z, n_k); % asymptotic loss

simTimer = tic;
fprintf('[%s] Starting simulation: Gaussian model ... \n', datestr(now, 'HH:MM:SS'));

for ik = 1:n_k
    for iz = 1:n_z
        kk = k_val(ik);
        zz = z_val(iz);
    
        % variance stablizing transformation in Gaussian noise model
        zz = 4*zz.*besseli(0,kk/2).^2./besseli(0,kk); 
        kk = kk/2;
    
        loss_tmp = nan(N_reps,1);
        a_loss_tmp = nan(N_reps,1);
        MI_tmp = nan(N_reps,1);
    
        for irep = 1:N_reps         
        [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
            Model_gaussian_noise(kk, zz, bb, nBins);
        end  
    
        loss(iz, ik)   = mean(loss_tmp,   'omitnan');
        a_loss(iz, ik) = mean(a_loss_tmp, 'omitnan');
        zz_mi(iz, ik)     = mean(MI_tmp,     'omitnan');
    end
   
    fprintf('%d/%d runs completed (%.0f%%) \n', ...
        ik, n_k, 100 * ik / n_k);
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_Gaussian.mat z_val k_val zz_mi loss a_loss;

%% Gaussian - fixed Expected FI
clear;

N_reps = 100;
bb = 5;
nBins = 25;

n_k = 20;

J_val = [1, 2, 4]; % Expected FI
k_val = logspace(log10(0.5), log10(10), n_k)'; % k
J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
z_val = repmat(J_val, [n_k 1])./J1;

zz_mi = nan(numel(J_val), n_k);  % JSD
loss = nan(numel(J_val), n_k);   % loss (JFD)
a_loss = nan(numel(J_val), n_k); % asymptotic loss

simTimer = tic;
fprintf('[%s] Starting simulation: Gaussian model (Fixed Expected FI) ... \n', datestr(now, 'HH:MM:SS'));

for iJ = 1:numel(J_val)
    for ik = 1:n_k
        kk = k_val(ik);
        zz = z_val(ik, iJ); 
    
        % variance stablizing transformation in Gaussian noise model
        zz = 4*zz.*besseli(0,kk/2).^2./besseli(0,kk); 
        kk = kk/2;
    
        loss_tmp = nan(N_reps,1);
        a_loss_tmp = nan(N_reps,1);
        MI_tmp = nan(N_reps,1);
    
        for irep = 1:N_reps         
        [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
            Model_gaussian_noise(kk, zz, bb, nBins);
        end  
    
        loss(iJ, ik)   = mean(loss_tmp,   'omitnan');
        a_loss(iJ, ik) = mean(a_loss_tmp, 'omitnan');
        zz_mi(iJ, ik)  = mean(MI_tmp,     'omitnan');

        fprintf('Expected FI = %d: %d/%d runs completed (%.0f%%) \n', ...
            J_val(iJ), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_Gaussian_fixed_FI.mat J_val z_val k_val zz_mi loss a_loss;


%% gain-modualted Poisson
clear;

N_reps = 100;
bb = 5;
nBins = 25;

n_k = 20;
n_z = 25;
k_val = logspace(log10(0.5), log10(10), n_k)'; % k
z_val = logspace(log10(0.1), log10(15), n_z)'; % z

scale_val = [0.2 0.5 1];
zz_mi = nan(numel(scale_val), n_z, n_k);  % JSD
loss = nan(numel(scale_val), n_z, n_k);   % loss (JFD)
a_loss = nan(numel(scale_val), n_z, n_k); % asymptotic loss

simTimer = tic;
fprintf('[%s] Starting simulation: Gain-modulated Poisson model ... \n', datestr(now, 'HH:MM:SS'));

for iscale = 1:numel(scale_val)
    for ik = 1: n_k  % k 
        for iz = 1:n_z %z        
            kk = k_val(ik);
            zz = z_val(iz);

            loss_tmp = nan(N_reps,1);
            a_loss_tmp = nan(N_reps,1);
            MI_tmp = nan(N_reps,1);

            for irep = 1:N_reps
            [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
                Model_poiss_gamma_noise(kk, zz, scale_val(iscale), bb, nBins);
            end  

            loss(iscale, iz, ik)   = mean(loss_tmp,   'omitnan');
            a_loss(iscale, iz, ik) = mean(a_loss_tmp, 'omitnan');
            zz_mi(iscale, iz, ik)  = mean(MI_tmp,     'omitnan');
        end
        fprintf('Scale = %.2f: %d/%d runs completed (%.0f%%) \n', ...
            scale_val(iscale), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_mPoisson.mat z_val k_val zz_mi loss a_loss scale_val;

%% gain-modulated Poisson - fixed Expected FI
clear;

N_reps = 100;
bb = 5;
nBins = 25;

n_k = 20;

J_val = 2; % mean Expected FI
scale_val = [0.2 0.5 1];
k_val = logspace(log10(0.5), log10(10), n_k)'; % k
J1 = k_val.*besseli(1,k_val)./besseli(0,k_val);
z_val = repmat(J_val, [n_k 1])./J1;

zz_mi = nan(numel(J_val), n_k);  % JSD
loss = nan(numel(J_val), n_k);   % loss (JFD)
a_loss = nan(numel(J_val), n_k); % asymptotic loss

simTimer = tic;
fprintf('[%s] Starting simulation: Gaim-modulated Poisson model (Fixed Expected FI) ... \n', datestr(now, 'HH:MM:SS'));

for iscale = 1:numel(scale_val)
    for ik = 1:n_k
        kk = k_val(ik);
        zz = z_val(ik); 
    
        loss_tmp = nan(N_reps,1);
        a_loss_tmp = nan(N_reps,1);
        MI_tmp = nan(N_reps,1);
    
        for irep = 1:N_reps
        [loss_tmp(irep), a_loss_tmp(irep), MI_tmp(irep)] = ...
            Model_poiss_gamma_noise(kk, zz, scale_val(iscale), bb, nBins);
        end 
    
        loss(iscale, ik)   = mean(loss_tmp,   'omitnan');
        a_loss(iscale, ik) = mean(a_loss_tmp, 'omitnan');
        zz_mi(iscale, ik)  = mean(MI_tmp,     'omitnan');

        fprintf('Expected FI = %d, Scale = %.2f: %d/%d runs completed (%.0f%%) \n', ...
            J_val, scale_val(iscale), ik, n_k, 100 * ik / n_k);
    end
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save sim_ancillary_info_mPoisson_fixed_FI.mat scale_val J_val z_val k_val zz_mi loss a_loss;







