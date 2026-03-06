% main_STSOFI.m
% Public release entry point:
%   1) Select a raw time-lapse TIFF stack
%   2) Preprocess in-memory (defocus background + slow temporal trend removal)
%   3) Run ST-SOFI reconstruction chunk-by-chunk and save SR results
%
% Notes:
% - No intermediate "processed stack" is saved.
% - Only the final super-resolution visualization is displayed.
% - Toolbox logs are captured and filtered to keep console output clean.

clear; clc; close all;

%% 0) Add code/toolbox paths
addpath(genpath('./STm'));
st_addpaths();  % centralized path management

%% 1) Select a raw TIFF time stack
[filename, pathname] = uigetfile({'*.tif'}, 'Select a raw TIFF time-stack');
if isequal(filename, 0)
    error('No file selected. Abort.');
end
fullpath = fullfile(pathname, filename);
fprintf('Selected file: %s\n', fullpath);

%% 2) GUI: essential parameters only (others are hidden defaults)
[P, S, chunkSize] = st_ui_params();

%% 3) Output directory (SR results only)
outDir = fullfile(pwd, 'Result', 'STSOFI');
if ~exist(outDir, 'dir'), mkdir(outDir); end

%% 4) Preprocess (in-memory)
fprintf('=== Step 1/2: Preprocess ===\n');
[result_stack, aux] = st_preprocess_stack(fullpath, P);

%% 5) Reconstruction + save
st_run_recon_chunk(result_stack, aux, P, S, chunkSize, outDir, filename);

fprintf('Done.\n');
