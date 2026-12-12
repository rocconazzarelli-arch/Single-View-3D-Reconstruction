<picture><source media="(prefers-color-scheme: dark)" srcset="docs/cover-dark.webp"><img src="docs/cover-light.webp" alt="A photo of a wall cabinet: its edges are extended to the vanishing points, then the cabinet becomes a 3D box and the camera that took the photo appears in front of it" width="100%"></picture>

# Single-View 3D Reconstruction

One photo of a wall cabinet, taken with an unknown camera. From the straight edges alone, this project recovers the
camera, the shape of the cabinet and the point the photo was taken from.

| | |
|---|---|
| Focal length | 728 px |
| Principal point | (806, 603) px, in a photo of 1600 × 1200 |
| Cabinet | 1.00 m long (this sets the scale), **0.40 m** high, **0.34 m** deep |
| Camera | 0.18 m along the cabinet, **0.53 m** in front of it, 0.11 m below its lower edge |
| Check | projected back on the photo, the model falls within **3 px** of every marked corner |

## How one photo is enough

| 1. Mark the edges | 2. Find where parallel lines meet |
|---|---|
| ![Lines and points marked on the photo](results/Exctracted_Features_Image.png) | ![The three vanishing points and the vanishing line](results/VanPoints%20and%20VanLine%20Image.png) |
| Lines along the three directions of the cabinet, plus a curve and an ellipse. Edges and corners are also detected automatically with Canny, Hough and Harris. | Parallel edges converge in the image. The three vanishing points belong to directions at right angles to each other, and this is the key to everything else. |

| 3. Calibrate and straighten | 4. Rebuild in 3D |
|---|---|
| ![The front of the cabinet seen straight on](results/Reconstruction_Of_Frontal_Facade.png) | ![The cabinet in 3D, with the curve and the camera](results/Bird%20View%203D%20Reconstruction.png) |
| The right angles give the *image of the absolute conic*, and from it the focal length and the principal point. The front can then be seen without perspective. | With the camera known, every plane is measured, the camera is placed in the scene, and the curve on the shelf is rebuilt point by point. |

## Run it

The original pipeline is in MATLAB. From the repository folder:

```matlab
addpath('src', 'src/Feature Points', 'results')
main
```

It first opens the photo to mark the points by hand. The points used for these results are saved in
`src/Feature Points`.

The calibration and the reconstruction can also be repeated in Python, with NumPy only. This prints the table above:

```bash
pip install numpy
python python/reconstruct.py
```

| Path | Contents |
|---|---|
| `src/main.m` | The whole pipeline |
| `src/ManualExtraction.m`, `src/AutomaticExtraction.m` | Marked and detected features |
| `src/get_IAC.m`, `src/AtoG.m`, `src/conic_param_geo2alg.m` | Calibration and conics |
| `python/reconstruct.py` | Calibration, pose and 3D model in NumPy |
| `results/` | Images of every step |
| [`report/`](report/IACV_HOMEWORK_REPORT.pdf) | The full derivation, with the mathematics |

Built for the *Image Analysis and Computer Vision* course at Politecnico di Milano.

## Author

Rocco Nazzarelli, MSc student in Computer Science and Engineering (Artificial Intelligence) at Politecnico di Milano.
