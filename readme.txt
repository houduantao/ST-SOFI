ST-SOFI
Spatiotemporal Background–Aware Super-Resolution Optical Fluctuation Imaging

Overview

This repository provides a MATLAB implementation of ST-SOFI, a spatiotemporal background–aware fluorescence fluctuation super-resolution framework.

The method is designed to improve the robustness and fidelity of SOFI-based super-resolution reconstruction under realistic experimental conditions, where fluorescence signals are often contaminated by out-of-focus background contributions and temporally non-stationary intensity variations.

Importantly, temporal non-stationarity is not limited to slow drifts or gradual photobleaching. In practical experiments, it may also manifest as abrupt or severe intensity changes, such as rapid photobleaching, illumination fluctuations, or sudden changes in sample state. These effects can significantly distort fluctuation statistics and introduce bias or artifacts in high-order cumulant estimation.

ST-SOFI performs spatiotemporal preprocessing in memory prior to reconstruction, suppressing these background components while preserving fast fluorescence fluctuations, and thereby enabling more reliable super-resolution imaging without modifying the optical system.

Key Features

Spatiotemporal background suppression
PSF-derived Fourier-domain estimation of defocus background
Temporal trend suppression based on second-order smoothness regularization

Automatic branching based on bleaching statistics
ROI-based exponential bleaching curve fitting
Adaptive decision between spatial-only and spatiotemporal processing

High-order fluctuation reconstruction
Support for arbitrary reconstruction orders (e.g., 2nd, 3rd, 4th)

Memory-efficient processing
Chunk-wise reconstruction for long time series
Single-precision computation for large datasets

Minimal user interface
Only essential physical and reconstruction parameters are exposed
All technical defaults are handled internally

Ready for open-source release
Fully English comments and console outputs
No intermediate files saved
Clear and reproducible workflow

Folder Structure

ST-SOFI
main_STSOFI.m Main entry point
PSF RW_lambda=488.tif Example PSF (488 nm)
PSF RW_lambda=565.tif Example PSF (565 nm)
PSF RW_lambda=610.tif Example PSF (610 nm)

STm
st_addpaths.m Path management
st_ui_params.m User parameter GUI
st_preprocess_stack.m Spatiotemporal preprocessing
st_pick_psf_file.m PSF selection utility
st_choose_lambda_gcv.m Optional GCV-based parameter selection
st_run_recon_chunk.m Chunk-wise ST-SOFI reconstruction

Result_All
STSOFI Output super-resolution results

Requirements

MATLAB R2018a or later (earlier versions may also work)
Image Processing Toolbox

The following helper functions must be available in the MATLAB path:
imreadstack
fourierInterpolation
kernel
cumulant
generate_rsf
SparseHessian_core (only required if sparsity option is enabled)

Quick Start

Launch MATLAB and set the repository root as the working directory.

Run the main script:
main_STSOFI

Select a raw fluorescence time-lapse TIFF stack when prompted.

Set reconstruction parameters in the GUI:
Wavelength (nm)
Numerical aperture (NA)
PSF depth ranges (depth_in, depth_out)
Reconstruction order (ACorder)
Pixel size and Fourier interpolation factor
Number of frames per reconstruction chunk

Results:
Super-resolution images are automatically saved in:
Result_All/STSOFI

Each reconstruction chunk is saved as an individual TIFF file.

Processing Workflow

Preprocessing
Camera offset correction
Spatial Gaussian pre-filtering
ROI-based bleaching curve fitting
PSF-based defocus background estimation
Optional temporal trend suppression

Reconstruction
Fourier interpolation
High-order autocumulant computation
Optional sparsity-continuity regularization
Final post-deconvolution enhancement

All preprocessing steps are performed in memory. Only the final super-resolution results are written to disk.

User-Exposed Parameters

Wavelength (nm)
Used for PSF selection and reconstruction

NA
Numerical aperture

depth_in
In-focus PSF half-width (z-index)

depth_out
Out-of-focus PSF half-width (z-index)

R2_thresh
Threshold for enabling spatiotemporal preprocessing

Pixel size (nm)
Camera pixel size

Fourier mag
Lateral Fourier interpolation factor

ACorder
Reconstruction order

Chunk size
Number of frames processed per reconstruction block

All other parameters (camera offset, smoothing strength, regularization strength, etc.) are internally managed using stable default values.

Reproducibility

The core reconstruction pipeline does not rely on random initialization.
Chunk-wise processing ensures deterministic results for a given input dataset.
All parameters used in each run are recorded in a run_log.txt file alongside the results.

Citation

If you use this code in your research, please cite the corresponding paper:

A formal citation entry can be added once the manuscript is published.

License

This code is provided for academic and research use only.
Please contact the authors for commercial licensing or redistribution inquiries.

Contact

For questions, bug reports, or collaboration inquiries, please open an issue or contact the authors directly.