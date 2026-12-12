function run_plot_figures()
% RUN_PLOT_FIGURES
%
% Reproduce Figure 5 reported in the paper.
%
% By default, this function uses the precomputed simulation results
% (.mat files) included with the source code and directly generates
% the corresponding figures.
%
% To regenerate all simulation results from scratch before plotting,
% set RUN_SIMULATIONS = true below.
%
% Usage:
%
%     run_plot_figures
%
% -------------------------------------------------------------------------
% Simulation scripts
% -------------------------------------------------------------------------
%
% sim_ancillary_info_all_models.m
%     Simulates ancillary information for the Poisson, Gaussian, and
%     modulated-Poisson encoding models.
%
% sim_ancillary_info_gaussian_approx.m
%     Simulates the comparison between the Poisson model and its
%     Gaussian approximation.
%
% sim_ancillary_info_varied_scale.m
%     Simulates the effect of varying the shared-gain scale parameter
%     in the modulated-Poisson model.
%
% -------------------------------------------------------------------------
% Plotting scripts
% -------------------------------------------------------------------------
%
% plot_error_distribution_all_models.m
%     Plots the error distributions for the different noise models.
%     This script performs the required calculations directly and does
%     not depend on precomputed .mat files.
%
% plot_ancillary_info_all_models.m
%     Plots ancillary information across the Poisson, Gaussian, and
%     modulated-Poisson models.
%
% plot_ancillary_info_gaussian_approx.m
%     Plots the comparison between the Poisson model and its Gaussian
%     approximation (using variance-stabilizing transformation).
%
% plot_ancillary_info_varied_scale.m
%     Plots the effect of varied scale (modulated Poisson model) on ancillary
%     information.
%
% -------------------------------------------------------------------------


%% Configuration

% Set this to true to regenerate all simulation results.
%
% Default = false because the precomputed .mat files required for
% plotting are already included with the source code.
%
% Note: rerunning the simulations may be computationally intensive.

RUN_SIMULATIONS = false;


%% Locate source-code directory

% This allows the code to work even if run_plot_figures is called from
% another MATLAB working directory.

rootDir = fileparts(mfilename('fullpath'));

oldDir = pwd;
cleanupObj = onCleanup(@() cd(oldDir));
cd(rootDir);

%% Add helper functions to the MATLAB path

helperDir = fullfile(fileparts(rootDir), 'helper');

if ~isfolder(helperDir)
    error('run_plot_figures:MissingHelperFolder', ...
        'Required helper folder was not found: %s', helperDir);
end

pathEntries = strsplit(path, pathsep);
if ispc
    helperOnPath = any(strcmpi(helperDir, pathEntries));
else
    helperOnPath = any(strcmp(helperDir, pathEntries));
end

if ~helperOnPath
    addpath(helperDir);
end


%% Optionally regenerate simulation results

if RUN_SIMULATIONS

    fprintf('\n');
    fprintf('============================================================\n');
    fprintf(' Regenerating simulation results\n');
    fprintf('============================================================\n\n');

    fprintf('1/3  Simulating all noise models...\n');
    run_isolated('sim_ancillary_info_all_models.m');

    fprintf('\n2/3  Simulating Gaussian approximation...\n');
    run_isolated('sim_ancillary_info_gaussian_approx.m');

    fprintf('\n3/3  Simulating varied scale parameter...\n');
    run_isolated('sim_ancillary_info_varied_scale.m');

    fprintf('\nSimulation results successfully regenerated.\n\n');

else

    fprintf('\n');
    fprintf('============================================================\n');
    fprintf(' Using precomputed simulation results\n');
    fprintf('============================================================\n\n');

    fprintf(['Precomputed .mat files are used by default.\n' ...
             'To regenerate the simulations from scratch, set\n' ...
             'RUN_SIMULATIONS = true in run_plot_figures.m.\n\n']);

    check_required_files();

end


%% Generate figures

fprintf('============================================================\n');
fprintf(' Generating figures\n');
fprintf('============================================================\n\n');


% -------------------------------------------------------------------------
% Error distributions across encoding models
% -------------------------------------------------------------------------

fprintf('1/4  Plotting error distributions...\n');

run_isolated('plot_error_distribution_all_models.m');


% -------------------------------------------------------------------------
% Ancillary information across noise models
% -------------------------------------------------------------------------

fprintf('2/4  Plotting ancillary information across noise models...\n');

run_isolated('plot_ancillary_info_all_models.m');


% -------------------------------------------------------------------------
% Gaussian approximation
% -------------------------------------------------------------------------

fprintf('3/4  Plotting Gaussian approximation results...\n');

run_isolated('plot_ancillary_info_gaussian_approx.m');


% -------------------------------------------------------------------------
% Effect of varied scale (gain-modulated Poisson model)
% -------------------------------------------------------------------------

fprintf('4/4  Plotting varied-scale results...\n');

run_isolated('plot_ancillary_info_varied_scale.m');


%% Finished

fprintf('\n');
fprintf('============================================================\n');
fprintf(' All figures generated successfully.\n');
fprintf('============================================================\n\n');

end


%% ========================================================================
% Local functions
% ========================================================================

function run_isolated(script_name)
% RUN_ISOLATED Run a script in an isolated function workspace.
%
% Some simulation and plotting scripts contain CLEAR commands. Running
% them inside this helper function prevents these commands from clearing
% variables in the main run_plot_figures function.

run(script_name);

end


function check_required_files()
% CHECK_REQUIRED_FILES
% Check whether all precomputed simulation results required by the
% plotting scripts are available.

required_files = {
    'sim_ancillary_info_Poisson.mat'
    'sim_ancillary_info_Poisson_fixed_FI.mat'
    'sim_ancillary_info_Gaussian.mat'
    'sim_ancillary_info_Gaussian_fixed_FI.mat'
    'sim_ancillary_info_mPoisson.mat'
    'sim_ancillary_info_mPoisson_fixed_FI.mat'
    'sim_ancillary_info_gaussian_approx.mat'
    'sim_ancillary_info_varied_scale.mat'
    };


missing_files = {};

for i = 1:numel(required_files)

    if ~isfile(required_files{i})
        missing_files{end+1} = required_files{i}; 
    end

end


if ~isempty(missing_files)

    fprintf('The following precomputed files are missing:\n\n');

    for i = 1:numel(missing_files)
        fprintf('    %s\n', missing_files{i});
    end

    error(['Required simulation results are missing. ' ...
           'Restore the corresponding .mat files or set ' ...
           'RUN_SIMULATIONS = true in run_plot_figures.m.']);

end

end


