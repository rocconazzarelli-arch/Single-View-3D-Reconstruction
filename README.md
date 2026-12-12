<picture><source media="(prefers-color-scheme: dark)" srcset="docs/cover-dark.webp"><img src="docs/cover-light.webp" alt="A photo of a wall cabinet with its edges extended until they meet at the vanishing points" width="100%"></picture>

# Single-View 3D Reconstruction & Camera Calibration

A MATLAB computer vision project implementing a complete geometric reconstruction pipeline from a single uncalibrated image.

The system extracts geometric features, estimates vanishing points, performs affine and metric rectification, recovers camera intrinsic parameters and camera pose, and reconstructs the scene geometry in 3D.

## Pipeline

- Manual extraction of lines, points, a semi-curve, and an ellipse
- Automatic feature extraction using Canny edge detection, Hough Transform, Harris corner detection, and Minimum Eigenvalue corner detection
- Vanishing points and vanishing line estimation
- Affine and metric rectification
- Camera calibration using the Image of the Absolute Conic (IAC)
- Frontal facade reconstruction
- Camera localization
- Recovery of world coordinates
- Final 3D reconstruction

## Results

### Affine Rectification
![Affine Rectification](results/affine_rectification.png)

### Camera Localization
![Camera Localization](results/camera_localization_base_selection.png)

### 3D Reconstruction
![3D Reconstruction](results/3d_reconstruction_bird_view.png)

## Repository Structure

```text
single-view-3d-reconstruction/
├── src/
│   ├── main.m
│   ├── ManualExtraction.m
│   ├── AutomaticExtraction.m
│   ├── AtoG.m
│   ├── conic_param_geo2alg.m
│   └── get_IAC.m
├── results/
│   ├── affine_rectification.png
│   ├── camera_localization_base_selection.png
│   └── 3d_reconstruction_bird_view.png
├── report/
│   └── IACV_HOMEWORK_REPORT.pdf
├── README.md
└── .gitignore
```

## Technologies & Concepts

MATLAB · Computer Vision · Projective Geometry · Homographies · Camera Calibration · 3D Reconstruction · Canny Edge Detection · Hough Transform · Harris Corner Detection · SVD · Image of the Absolute Conic

## Full Report

The complete mathematical derivation, methodology and results are available in [`report/IACV_HOMEWORK_REPORT.pdf`](report/IACV_HOMEWORK_REPORT.pdf).

## Author

**Rocco Nazzarelli**  
M.Sc. Computer Science and Engineering – Artificial Intelligence  
Politecnico di Milano
