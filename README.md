# Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera

Code for the paper published in *Structural Control and Health Monitoring* (2021).
**DOI:** [https://doi.org/10.1002/stc.2713](https://doi.org/10.1002/stc.2713)

> ## 📌 Please cite this work
> **If you use this code, in whole or in part, please cite the paper below.**
> Citing it is how the authors get credit for making the code freely available.
>
> Jana, D., & Nagarajaiah, S. (2021). Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera. *Structural Control and Health Monitoring*, 28(5), e2713. https://doi.org/10.1002/stc.2713

```bibtex
@article{jana2021dubrovnik,
  title   = {Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera},
  author  = {Jana, Debasish and Nagarajaiah, Satish},
  journal = {Structural Control and Health Monitoring},
  volume  = {28},
  number  = {5},
  pages   = {e2713},
  year    = {2021},
  doi     = {10.1002/stc.2713}
}
```

GitHub's **"Cite this repository"** button (right sidebar) gives the same citation in APA and BibTeX formats.

## Overview

A fully non-contact method to measure **stay-cable tension** from video recorded with a **moving handheld camera** far from the bridge (Dubrovnik cable-stayed bridge):

- camera motion is detected by tracking fixed objects (bridge deck and pylon) with the Kanade–Lucas–Tomasi (KLT) feature tracker, and removed with an affine transformation estimated by RANSAC;
- cable vibration is extracted from the stabilized video with phase-based motion estimation;
- the time-varying dominant frequency is tracked with the short-time Fourier transform (STFT), and the real-time cable tension follows from taut-string theory.

## Repository structure

| Folder | What it contains |
|---|---|
| `1_video_cropping/` | Cropping the cable region from the raw videos |
| `2_video_stabilization/`, `3_stabilization_video3/` | Removing hand-held camera motion (video stabilization) |
| `4_displacement_frequency_tension/` | Phase-based displacement extraction, frequency tracking (STFT), tension calculation, and the final figures |
| `5_video1_analysis/` | The same analysis for video 1, frequency-response and publication plots |
| `third_party/` | Empty: place the external toolboxes listed below here |

All code is MATLAB.

## Requirements

- MATLAB with the Computer Vision, Image Processing and Signal Processing Toolboxes
- the third-party code listed below

## Data

The bridge videos are **not** included. Please contact the corresponding author about data access.

## Third-party code

Not included (they belong to their authors); put them in `third_party/` and add it to the MATLAB path:

- **Phase-based video motion processing** (N. Wadhwa, M. Rubinstein, F. Durand and W. T. Freeman, MIT), which provides the `PhaseBased/` functions and the complex steerable pyramid helpers (`pyrToolsExt`, `Filters`, `Util`). Note its own license terms.
- **matlabPyrTools** (E. Simoncelli), the image pyramid toolbox the phase-based code relies on.
- **MathWorks video-stabilization example** (Computer Vision Toolbox documentation). `VideoStabilizer1.m` was a copy of that example and is not included.

## Notes

This is research code released as it was used for the paper. It has been organized, but not rewritten.

- In `4_displacement_frequency_tension/displacement_extractionPart_3NewTry.m`, the lines that save `CableN_Freq_Tension_Final.mat` are commented out; uncomment them before running `Final_plots_with_STFT_dubrovnik_publish.m`.
- These are the analysis scripts from the first submission (2019). A few figure scripts revised in 2020 during peer review were not found in the authors' archive; the method and results are unchanged.
- Several plotting scripts load intermediate results (`TimeDomN.mat`, `FreqDomN.mat`, `CableN_TimeSeries_FreqResp.mat`) whose `save` lines are commented out in the analysis scripts; uncomment them as needed.

## License

Released under the [MIT License](LICENSE). **If you use this code, please cite the paper above.**

## Contact

Debasish Jana: debasish.jana@colostate.edu
