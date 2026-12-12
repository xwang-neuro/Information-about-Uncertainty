function run_plot_figures()
% RUN_PLOT_FIGURES
%
% Reproduce Figure 6 comparing two mechanisms of reduced memory
% precision:
%
%   1. Increasing external noise
%   2. Weakening population activity
%
% By default, this function uses the precomputed simulation results:
%
%     external_noise.mat
%     weakening_activity.mat
%
% To regenerate these simulation results from scratch, set
%
%     RUN_SIMULATION = true;
%
% below.
%
% Usage:
%
%     run_plot_figures
%
% -------------------------------------------------------------------------
% Simulation
% -------------------------------------------------------------------------
%
% sim_ancillary_info.m
%     Simulates the effects of increasing external noise and weakening
%     neural population activity on Expected Fisher information and ancillary information.
%
%     The simulation results are saved as:
%
%         external_noise.mat
%         weakening_activity.mat
%
% -------------------------------------------------------------------------
% Plotting
% -------------------------------------------------------------------------
%
% plot_external_vs_weakening.m
%     Compares the two mechanisms after matching their marginal error
%     distributions by circular standard deviation, and plots the
%     corresponding error distribution and ancillary information results.
%
% -------------------------------------------------------------------------


%% Configuration

% Set to true to regenerate the simulation results from scratch.
%
% Default = false because precomputed .mat files are included with
% the source code.

RUN_SIMULATION = false;


%% Locate source-code directory

% This allows the function to work even when called from another
% MATLAB working directory.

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

%% Optional: regenerate simulation results

if RUN_SIMULATION

    fprintf('\n');
    fprintf('============================================================\n');
    fprintf(' Regenerating simulation results\n');
    fprintf('============================================================\n\n');

    fprintf('Simulating external-noise and weakening-activity conditions...\n');

    run_isolated('sim_ancillary_info.m');

    fprintf('\nSimulation completed successfully.\n\n');

else

    fprintf('\n');
    fprintf('============================================================\n');
    fprintf(' Using precomputed simulation results\n');
    fprintf('============================================================\n\n');

    fprintf(['Precomputed .mat files are used by default.\n' ...
             'To regenerate the simulations from scratch, set\n' ...
             'RUN_SIMULATION = true in run_plot_figures.m.\n\n']);

    check_required_files();

end


%% Generate figures

fprintf('============================================================\n');
fprintf(' Generating figures\n');
fprintf('============================================================\n\n');

fprintf('Plotting external-noise vs weakening-activity comparison...\n');

run_isolated('plot_external_vs_weakening.m');


%% Finished

fprintf('\n');
fprintf('============================================================\n');
fprintf(' Figures generated successfully.\n');
fprintf('============================================================\n\n');

end


%% ========================================================================
% Local functions
% ========================================================================

function run_isolated(script_name)
% RUN_ISOLATED Run a script in an isolated function workspace.
%
% The simulation and plotting scripts contain CLEAR commands.
% Running them inside this helper function prevents these commands from
% clearing variables in the main run_plot_figures function.

run(script_name);

end


function check_required_files()
% CHECK_REQUIRED_FILES
% Check whether the precomputed simulation results required for plotting
% are available.

required_files = {
    'external_noise.mat'
    'weakening_activity.mat'
    };

missing_files = {};

for i = 1:numel(required_files)

    if ~isfile(required_files{i})
        missing_files{end+1} = required_files{i}; %#ok<AGROW>
    end

end


if ~isempty(missing_files)

    fprintf('The following precomputed files are missing:\n\n');

    for i = 1:numel(missing_files)
        fprintf('    %s\n', missing_files{i});
    end

    error(['Required simulation results are missing. ' ...
           'Restore the corresponding .mat files or set ' ...
           'RUN_SIMULATION = true in run_plot_figures.m.']);

end

end