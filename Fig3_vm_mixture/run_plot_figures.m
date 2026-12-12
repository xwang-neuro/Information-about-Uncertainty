function run_plot_figures()
% RUN_PLOT_FIGURES
%
% Reproduce the simulation figures for the variable-precision
% (von Mises mixture) model.
%
% By default, this function uses the precomputed simulation results
% stored in:
%
%     sim_data_vm_mixture.mat
%
% and directly generates the figures reported in the paper.
%
% To regenerate the simulation results from scratch, set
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
% sim_vm_mixture_data.m
%     Simulates the von Mises mixture model with Gamma-distributed
%     precision and computes metacognitive information (MIe),
%     information loss, and its asymptotic approximation.
%
%     The simulation results are saved as:
%
%         sim_data_vm_mixture.mat
%
%     Note: this simulation can be computationally intensive.
%
% -------------------------------------------------------------------------
% Plotting
% -------------------------------------------------------------------------
%
% plot_vm_mixture.m
%     Visualizes the Gamma distributions of observed Fisher information
%     for different levels of mean precision and variability.
%
% plot_ancillary_info.m
%     Loads sim_data_vm_mixture.mat and plots information loss,
%     asymptotic information loss, and metacognitive information (MIe).
%
% -------------------------------------------------------------------------


%% Configuration

% Set to true to regenerate the simulation results from scratch.
%
% Default = false because the precomputed simulation result
% sim_data_vm_mixture.mat is included with the source code.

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

    fprintf('Running von Mises mixture simulation...\n');

    run_isolated('sim_vm_mixture_data.m');

    fprintf('\nSimulation completed successfully.\n\n');

else

    fprintf('\n');
    fprintf('============================================================\n');
    fprintf(' Using precomputed simulation results\n');
    fprintf('============================================================\n\n');

    fprintf(['The precomputed file sim_data_vm_mixture.mat is used.\n' ...
             'To regenerate the simulation from scratch, set\n' ...
             'RUN_SIMULATION = true in run_plot_figures.m.\n\n']);

    check_required_file();

end


%% Generate figures

fprintf('============================================================\n');
fprintf(' Generating figures\n');
fprintf('============================================================\n\n');


% -------------------------------------------------------------------------
% Distribution of observed Fisher information
% -------------------------------------------------------------------------

fprintf('1/2  Plotting observed Fisher-information distributions...\n');

run_isolated('plot_vm_mixture.m');


% -------------------------------------------------------------------------
% Ancillary information
% -------------------------------------------------------------------------

fprintf('2/2  Plotting ancillary-information results...\n');

run_isolated('plot_ancillary_info.m');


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
% Some simulation and plotting scripts contain CLEAR commands.
% Running them inside this helper function prevents these commands from
% clearing variables in the main run_plot_figures function.

run(script_name);

end


function check_required_file()
% CHECK_REQUIRED_FILE
% Check whether the precomputed simulation result required for plotting
% is available.

required_file = 'sim_data_vm_mixture.mat';

if ~isfile(required_file)

    error(['Missing precomputed simulation file: ' required_file newline ...
           'Restore the provided .mat file or set ' ...
           'RUN_SIMULATION = true in run_plot_figures.m.']);

end

end