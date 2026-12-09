% =========================================================================
% Example: Compute the Modulation Power Spectrum (MPS) /
%          Modulation Response Function (MRF)
%
% Authors: Huet, M.-Ph., & Elhilali, M.
% Email:   mphuet@jhu.edu
% Date:    2025-07-16
% Update:  2026-12-08
%
% Description:
% This script illustrates how to compute a spectrotemporal modulation
% profile using a two-dimensional Gabor filterbank.
%
% The same computational framework can be applied to:
%   - An acoustic spectrogram to compute the MPS.
%   - A neurally reconstructed spectrogram to compute the MRF.
%
% For MRF computation, replace the acoustic spectrogram with a
% reconstructed spectrogram and adjust the corresponding sampling
% rate, frequency axis, and modulation parameters.
%
% Dependencies:
%   - MATLAB
%   - Signal Processing Toolbox
%   - Auditory Modeling Toolbox (AMT): https://amtoolbox.org/
%
% Run this script from the root directory of the repository.
%
% If you use this code in your research, please cite:
%
% Huet, MP., & Elhilali, M. (2026).
% The shape of attention reflects flexible filtering of natural
% speech modulations.
% Communications Biology, 9, 1107.
% https://doi.org/10.1038/s42003-026-10265-1
%
% =========================================================================

clear; close all; clc;

%% 0. Check dependencies

% Add the MatGabor functions to the MATLAB path
addpath(genpath('functions'));

% Check whether the Auditory Modeling Toolbox (AMT) is available
if exist('amt_start', 'file') ~= 2
    error(['Auditory Modeling Toolbox (AMT) not found in the MATLAB path. ' ...
           'Please install AMT and run amt_start before running this script. ' ...
           'AMT is available at https://amtoolbox.org/']);
end


%% 1. Parameters

% -------------------------------------------------------------------------
% AUDITORY SPECTROGRAM
% -------------------------------------------------------------------------

FMIN = 125;                % Minimum acoustic frequency (Hz)
FMAX = 8000;               % Maximum acoustic frequency (Hz)
CHANPEROCTAVES = 16;       % Number of frequency channels per octave
DOWNFS = 100;              % Target spectrogram sampling rate (Hz)

% -------------------------------------------------------------------------
% SPECTROTEMPORAL MODULATION FILTERBANK
% -------------------------------------------------------------------------
%
% Temporal modulation rate (Hz):
% Describes how rapidly acoustic energy fluctuates over time.
%
% Spectral modulation scale (cycles/octave):
% Describes how rapidly acoustic energy varies across log-frequency.
%
% Modulation rates and scales are defined on logarithmic (base 2) axes.
%
% Temporal rates:  2^MIN_RATE  to 2^MAX_RATE  (Hz)
% Spectral scales: 2^MIN_SCALE to 2^MAX_SCALE (cycles/octave)
%
% STEP_RATE and STEP_SCALE determine the spacing between modulation
% frequencies on their respective logarithmic axes.
%
% The accessible modulation frequencies depend on the temporal sampling
% rate, spectral resolution, and duration of the input spectrogram.

MIN_RATE = -1;             % Minimum temporal rate: 0.5 Hz
MAX_RATE = 5;              % Maximum temporal rate: 32 Hz
STEP_RATE = 0.25;          % Temporal rate spacing (log2 units)

MIN_SCALE = -1;            % Minimum spectral scale: 0.5 cycles/octave
MAX_SCALE = 2;             % Maximum spectral scale: 4 cycles/octave
STEP_SCALE = 0.25;         % Spectral scale spacing (log2 units)


%% 2. Load and preprocess audio

% Replace this file with your own audio signal to compute its MPS.
audio_file = 'examples/audio.wav';

[x, fs] = audioread(audio_file);

% Convert to mono and normalize the acoustic waveform
x = mean(x, 2);
x = (x - mean(x)) / std(x);
x = x / max(abs(x)) * 0.98;

%% 3. Compute and plot the auditory spectrogram

% Compute a cochlear spectrogram with logarithmically spaced
% frequency channels.
%
% Outputs:
%   y     - Auditory spectrogram (time x frequency)
%   time  - Time axis (seconds)
%   freqs - Center frequencies of the spectral channels (Hz)

[y, time, freqs] = GetSpectrogram(x, fs, FMIN, FMAX, CHANPEROCTAVES);

% Spectrogram duration (seconds)
tmin = size(y, 1) / fs;

% Visualize the auditory spectrogram
figure;
PlotSpectrogram(y, time, freqs);
title('Spectrogram');

% Resample the spectrogram along the temporal dimension to reduce
% computational cost during the modulation analysis.
y = resample(y, DOWNFS, fs);

% Update the time axis following resampling
time = (0:size(y, 1)-1) / DOWNFS;

%% 4. Compute the spectrotemporal modulation profile

% For MRF computation, the modulation analysis below can be applied
% directly to a spectrogram reconstructed from neural responses.
%
% In this case, provide:
%   y     - Reconstructed spectrogram (time x frequency)
%   freqs - Center frequencies of the spectral channels (Hz)
%   DOWNFS - Temporal sampling rate of the spectrogram (Hz)
%
% FMIN, FMAX, CHANPEROCTAVES, and tmin must also match the
% characteristics of the reconstructed spectrogram.
%
% The neural reconstruction procedure is not included in this example.


% -------------------------------------------------------------------------
% 4.1. Define the modulation frequencies
% -------------------------------------------------------------------------

% Generate the temporal and spectral modulation frequencies used
% to construct the two-dimensional Gabor filterbank.

[omegas_t, omegas_f] = GetOmegas( ...
    [MIN_RATE, MAX_RATE, STEP_RATE], ...
    [MIN_SCALE, MAX_SCALE, STEP_SCALE], ...
    DOWNFS, FMIN, FMAX, CHANPEROCTAVES, tmin);


% -------------------------------------------------------------------------
% 4.2. Apply the spectrotemporal Gabor filterbank
% -------------------------------------------------------------------------

% Compute the spectrotemporal modulation representation of the
% input spectrogram.

STM = GetRS(y, DOWNFS, freqs, omegas_t, omegas_f);

% -------------------------------------------------------------------------
% 4.3. Fold the modulation representation
% -------------------------------------------------------------------------

% Reorganize and fold the modulation representation to obtain
% the final modulation profile.

STM = PermuteFold(STM, omegas_t, omegas_f);

%% 5. Plot the spectrotemporal modulation profile

% Visualize the modulation profile as a function of temporal
% modulation rate (Hz) and spectral modulation scale (cycles/octave).

figure;
PlotRS(STM, omegas_t, omegas_f, 'STM profile for audio');
