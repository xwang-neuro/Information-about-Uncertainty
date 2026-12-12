function run_plot_figures()
% RUN_PLOT_FIGURES
%
% Reproduce the analytical Fisher information results reported in Figure S2.
%
% This analysis is fully analytical and does not require precomputed
% simulation results (.mat files).
%
% Running this function executes:
%
%     plot_Fisher_info_analytic.m
%
% which computes and visualizes the expected Fisher information,
% variance of Fisher information, and asymptotic information loss
% for the Poisson, Gaussian, and modulated-Poisson encoding models.
%
% Usage:
%
%     run_plot_figures
%
% -------------------------------------------------------------------------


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


%% Generate figure

fprintf('\n');
fprintf('============================================================\n');
fprintf(' Generating analytical Fisher information related results\n');
fprintf('============================================================\n\n');

run_isolated('plot_FI_analytic.m');


%% Finished

fprintf('\n');
fprintf('============================================================\n');
fprintf(' Figure generated successfully.\n');
fprintf('============================================================\n\n');

end


%% ========================================================================
% Local function
% ========================================================================

function run_isolated(script_name)
% RUN_ISOLATED Run a script in an isolated function workspace.
%
% The plotting script contains CLEAR commands. Running it inside this
% helper function prevents these commands from clearing variables in
% the main run_plot_figures function.

run(script_name);

end