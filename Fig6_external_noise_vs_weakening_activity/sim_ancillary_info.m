%% effect of increasing external noise
clear;
k = 2; z = 5;

M = 200; nxhat = 201;  
mu = circspace(M)';
xhat = circspace(nxhat);
dx = xhat(2)-xhat(1);


reps = 1e5;  % number of samples

sigma_square_val = 0:0.1:5;

repetitions = 100; % independent repetition

hProgress = waitbar(0, 'Starting simulation...', 'Name', 'Increasing external noise');

simTimer = tic;
fprintf('[%s] Starting simulation: Increasing external noise ... \n', datestr(now, 'HH:MM:SS'));

for i = 1:numel(sigma_square_val)       
    % Von Mises tuning curve (mean normalized to z/M)
    fun = @(X) z/M * exp(k*(cos(X))) / besseli(0,k);
    f = fun(mu);
    D = fun(mu-xhat);

    for ireps = 1:repetitions
    
    % Poisson noise
    r = poissrnd(repmat(f,1,reps));    
    LL = log(D')*r;
    L =  exp(LL)./sum(exp(LL))/2/pi*nxhat;   
    
    % add external noise (convoluting a normal distribution)
    if i>1
        sigma_square = sigma_square_val(i); % external noise, sigma square
        g = normpdf(xhat,0, sqrt(sigma_square));  % true value at 0
        for j = 1:reps
            L(:,j) = circconv(L(:,j)', g)*dx;
        end
    end    

    L = laplace_smoothing(L, nxhat, reps);
    LL = log(L);
    H_L = -sum(L.*LL)/log(2)*2*pi/nxhat;
    H_L_mean = mean(H_L);

    ix = randmax(LL);
    ML = xhat(ix);
       
    centerLoc = find(xhat == 0);
    
    ddLL = circgradient(circgradient(LL,xhat),xhat); % 2nd derivative of LL
    OI = -alignarray(ddLL', repmat(centerLoc, [1 reps])); % Observed (Fisher) information
    mJ_tmp(ireps) = mean(OI);
    a_loss_tmp(ireps) = var(OI)/mean(OI);
      
    L_c = nan(size(L));
    for ir = 1:reps
        temp = circshift(L(:,ir),centerLoc-ix(ir));  % true value = 0
        L_c(:,ir) = temp;
    end
    expL = mean(L_c,2);     % Expected likelihood
    expL = expL./sum(expL)/2/pi*nxhat;
    
    circ_sd_tmp(ireps) = cstd(xhat,expL);
    
    H_expL = -sum(expL.*log(expL))/log(2)*2*pi/nxhat;   

    loss_tmp(ireps) = F_fun(expL,xhat)-mean(F_fun(L_c,xhat));
    
    MI_tmp(ireps) = H_expL - H_L_mean;
    end

    mJ(i) = mean(mJ_tmp);
    a_loss_tmp(i) = mean(a_loss_tmp);

    if isgraphics(hProgress)
    waitbar(i / numel(sigma_square_val), hProgress, sprintf( ...
        '%d/%d runs completed (%.0f%%), sigma_square = %.2g', ...
        i, numel(sigma_square_val), 100 * i / numel(sigma_square_val), sigma_square_val(i)));
    end

end

if isgraphics(hProgress)
    close(hProgress);
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save external_noise.mat k z sigma_square_val circ_sd mJ loss a_loss MI;


%% Effect of weakening activity
clear;

k = 2; 

a_loss_anlytic = k*besseli(2,k)/besseli(1,k) + 1;

z_val = 5:-0.2:0.2;

reps = 1e5;  % number of samples

repetitions = 100; % independent repetition

M = 200; nxhat = 201;  
mu = circspace(M)';
xhat = circspace(nxhat);
dx = xhat(2)-xhat(1);

hProgress = waitbar(0, 'Starting simulation...', 'Name', 'Weakening activity');

simTimer = tic;
fprintf('[%s] Starting simulation: Weakening activity ... \n', datestr(now, 'HH:MM:SS'));

for i = 1:numel(z_val)
       
    z = z_val(i);
    
    % Von Mises tuning curve (mean normalized to z/M)
    fun = @(X) z/M * exp(k*(cos(X))) / besseli(0,k);
    f = fun(mu);
    D = fun(mu-xhat);
    
    for ireps = 1:repetitions
        % Poisson noise
        r = poissrnd(repmat(f,1,reps));    
        LL = log(D')*r;
    
        ix = randmax(LL);
        ML = xhat(ix);
          
        centerLoc = find(xhat == 0);
        
        ddLL = circgradient(circgradient(LL,xhat),xhat); % 2nd derivative of LL
        OI = -alignarray(ddLL', repmat(centerLoc, [1 reps])); % Observed (Fisher) information
        mJ_tmp(ireps) = mean(OI);
        a_loss_tmp(ireps) = var(OI)/mean(OI);
        
        L =  exp(LL)./sum(exp(LL))/2/pi*nxhat; 
        L = laplace_smoothing(L, nxhat, reps);
        LL = log(L);
        H_L = -sum(L.*LL)/log(2)*2*pi/nxhat;
        H_L_mean = mean(H_L);
        
        % likelihood centered on the same location   
        L_c = nan(size(L));
        for ir = 1:reps
            temp = circshift(L(:,ir),centerLoc-ix(ir));  % true value = 0
            L_c(:,ir) = temp;
        end
        expL = mean(L_c,2);     % expected likelihood
        expL = expL./sum(expL)/2/pi*nxhat;
        
        p_err_tmp(:,ireps) = expL;
    
        circ_sd_tmp(ireps) = cstd(xhat,expL);
        
        H_expL = -sum(expL.*log(expL))/log(2)*2*pi/nxhat;   
    
        loss_tmp(ireps) = F_fun(expL,xhat)-mean(F_fun(L_c,xhat));
        
        MI_tmp(ireps) = H_expL - H_L_mean;
    end

    mJ(i) = mean(mJ_tmp);
    a_loss(i) = mean(a_loss_tmp);
    circ_sd(i) = mean(circ_sd_tmp);
    loss(i) = mean(loss_tmp);
    MI(i) = mean(MI_tmp);
    p_err(:,i) = mean(p_err_tmp, 2);

    if isgraphics(hProgress)
        waitbar(i / numel(z_val), hProgress, sprintf( ...
            '%d/%d runs completed (%.0f%%), z = %.2g', ...
            i, numel(z_val), 100 * i / numel(z_val), z_val(i)));
    end
end

if isgraphics(hProgress)
    close(hProgress);
end

elapsedSeconds = toc(simTimer);
fprintf('[%s] Simulation finished (%.2f s).\n', ...
    datestr(now, 'HH:MM:SS'), elapsedSeconds);

save weakening_activity.mat k z_val circ_sd mJ loss a_loss MI;



