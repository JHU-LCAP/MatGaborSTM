# STM MATLAB functions (MatGabor)

MATLAB functions to compute **spectrotemporal modulation representations** using a two-dimensional Gabor filterbank.

This pipeline allows you to:
- Compute a **cochlear spectrogram** from an acoustic waveform.
- Compute a **Modulation Power Spectrum (MPS)** from an acoustic spectrogram.
- Compute a **Modulation Response Function (MRF)** from a spectrogram reconstructed from neural responses.

## Overview

Spectrotemporal modulations characterize the joint temporal and spectral variations of acoustic energy along two dimensions:

- **Temporal modulation rate (Hz):** describes how rapidly acoustic energy fluctuates over time.
- **Spectral modulation scale (cycles/octave):** describes how rapidly acoustic energy varies across logarithmic frequency.

The same Gabor-based computational framework can be applied to acoustic and neurally reconstructed spectrograms:

- **MPS:** characterizes the spectrotemporal modulation content of an acoustic signal.
- **MRF:** characterizes the spectrotemporal modulation content of a spectrogram reconstructed from neural responses.

For further details on the methodology and its application to neural data, please refer to the associated publication (Huet & Elhilali, 2026).

---

## Example output

### Spectrogram

![Spectrogram](examples/Spectrogram.png)

### Modulation profile

![Modulation profile](examples/STM.png)

---

## Getting started

Clone or download this repository and navigate to its root directory in MATLAB.

Add the functions to your MATLAB path:

```matlab
addpath(genpath('functions'));
```

Make sure that the Auditory Modeling Toolbox (AMT) is installed and initialized (see Dependencies below).

Then run the script provided in the `examples/` folder.

The example illustrates the complete pipeline:
1. Load and normalize an acoustic waveform.
2. Compute a cochlear spectrogram.
3. Resample the spectrogram along the temporal dimension.
4. Define the temporal and spectral modulation frequencies.
5. Compute the spectrotemporal modulation representation.
6. Visualize the resulting modulation profile.

---

## Modulation parameters

The temporal and spectral modulation frequencies can be customized in the example script.

| Parameter | Description | Default |
| --- | --- | --- |
| `FMIN` | Minimum acoustic frequency (Hz) | 125 |
| `FMAX` | Maximum acoustic frequency (Hz) | 8000 |
| `CHANPEROCTAVES` | Number of frequency channels per octave | 16 |
| `DOWNFS` | Temporal sampling rate for modulation analysis (Hz) | 100 |
| `MIN_RATE` | Minimum temporal modulation rate (log2) | -1 |
| `MAX_RATE` | Maximum temporal modulation rate (log2) | 5 |
| `STEP_RATE` | Temporal modulation spacing (log2) | 0.25 |
| `MIN_SCALE` | Minimum spectral modulation scale (log2) | -1 |
| `MAX_SCALE` | Maximum spectral modulation scale (log2) | 2 |
| `STEP_SCALE` | Spectral modulation spacing (log2) | 0.25 |

Temporal modulation rates and spectral modulation scales are defined on logarithmic (base 2) axes.

The default parameters correspond to:
- Temporal modulation rates ranging from **0.5 to 32 Hz**.
- Spectral modulation scales ranging from **0.5 to 4 cycles/octave**.

These parameters can be adjusted depending on the characteristics of the input spectrogram and the modulation frequencies of interest.

The accessible modulation frequencies depend on the temporal sampling rate, spectral resolution, and duration of the input spectrogram.

---

## Using your own data

### Acoustic signals (MPS)

To compute the MPS of your own acoustic signal, replace the audio file specified in the example script:

```matlab
audio_file = 'examples/audio.wav';
```

Adjust the spectrogram and modulation parameters as needed.

### Reconstructed spectrograms (MRF)

The modulation analysis can also be applied directly to an existing spectrogram, including spectrograms reconstructed from neural responses.

The required inputs are:

- `y`: spectrogram matrix (time samples × frequency channels).
- `fs`: temporal sampling rate of the spectrogram (Hz).
- `freqs`: center frequencies of the spectral channels (Hz).

The frequency channels should be uniformly spaced on a logarithmic frequency axis.

To compute an MRF, skip the audio loading and cochlear spectrogram computation steps and use your reconstructed spectrogram as input to the modulation analysis.

Make sure that the sampling rate, frequency axis, and modulation parameters match the characteristics of your reconstructed spectrogram.

The neural decoding procedure used to reconstruct spectrograms from neural responses is not included in this repository.

---

## Main functions

| Function | Description |
| --- | --- |
| `GetSpectrogram` | Computes a cochlear spectrogram from an acoustic waveform. |
| `GetOmegas` | Defines the temporal and spectral modulation frequencies. |
| `GetRS` | Computes the spectrotemporal modulation representation using a Gabor filterbank. |
| `PermuteFold` | Reorganizes and folds the modulation representation. |
| `PlotSpectrogram` | Visualizes the spectrogram. |
| `PlotRS` | Visualizes the spectrotemporal modulation profile. |

---

## Dependencies

This code requires:
- MATLAB
- MATLAB Signal Processing Toolbox
- Auditory Modeling Toolbox (AMT)

Download AMT: https://amtoolbox.org

Add AMT to your MATLAB path:

```matlab
addpath(genpath('path_to_amtoolbox'));
```

Initialize the toolbox:

```matlab
amt_start;
```

The Auditory Modeling Toolbox is used for cochlear spectrogram computation.

When using AMT, please cite the appropriate reference for the installed version:

- Søndergaard, P. L., & Majdak, P. (2013).
  The Auditory Modeling Toolbox.
  In J. Blauert (Ed.), *The Technology of Binaural Listening*
  (pp. 33–56). Springer.

- Majdak, P., Hollomey, C., & Baumgartner, R. (2022).
  AMT 1.x: A toolbox for reproducible research in auditory modeling.
  *Acta Acustica*, 6, 19.
  https://doi.org/10.1051/aacus/2022011

---

## Example audio

The example audio file is derived from the **LJ Speech Dataset** (public domain):

https://keithito.com/LJ-Speech-Dataset/

---

## Data availability

The data associated with the publication are publicly available on Zenodo:

Huet, M.-P., & Elhilali, M. (2026).
The shape of attention reflects flexible filtering of natural speech modulations. [Data set].
Zenodo. https://doi.org/10.5281/zenodo.19745687

---

## Citation

If you use this code in your research, please cite the following publication:

Huet, M.-P., & Elhilali, M. (2026).
The shape of attention reflects flexible filtering of natural speech modulations.
*Communications Biology*, 9, 1107.
https://doi.org/10.1038/s42003-026-10265-1

```bibtex
@article{huet2026shape,
  title={The shape of attention reflects flexible filtering of natural speech modulations},
  author={Huet, Moira-Phoebe and Elhilali, Mounya},
  journal={Communications Biology},
  volume={9},
  pages={1107},
  year={2026},
  doi={10.1038/s42003-026-10265-1},
  url={https://doi.org/10.1038/s42003-026-10265-1}
}
```

---

## Contact

For questions regarding the implementation or its application to neural data, please contact:

Moira-Phoebe Huet, Ph.D.  
Johns Hopkins University  
mphuet@jhu.edu
