# STM MATLAB functions

MATLAB functions to compute **spectrotemporal modulation representations** from audio signals and reconstructed spectrograms.

This pipeline allows you to:
- Compute a **cochlear spectrogram**
- Compute a **Modulation Power Spectrum (MPS)** from an acoustic signal
- Compute a **Modulation Response Function (MRF)** from a reconstructed spectrogram

## Example output

### Spectrogram

![Spectrogram](examples/Spectrogram.png)

### Modulation profile

![Modulation profile](examples/STM.png)

---

## Getting started

Add the functions to your MATLAB path:

```matlab
addpath(genpath('path_to_repo/functions'));
```

Then run one of the scripts in the `examples/` folder.

---

## Dependencies

This code requires:
- MATLAB
- Auditory Modeling Toolbox (AMT), version 0.9.9

Download AMT: https://amtoolbox.org

Add it to your MATLAB path:

```matlab
addpath(genpath('path_to_amtoolbox'));
```

The Auditory Modeling Toolbox is used for auditory spectrogram computation.

When using AMT, please cite:

Søndergaard, P. L., & Majdak, P. (2013).
The Auditory Modeling Toolbox.
In J. Blauert (Ed.), *The Technology of Binaural Listening*
(pp. 33–56). Springer.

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
