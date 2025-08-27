# Dynamic Sparse-View Tomography Physics-Inspired Dataset and Radiance-Field Baseline
<img src="figures/flow.png" width="700">

## Overview
Reconstructing the 3D evolution of physical systems from only a handful of X-ray projections is a fundamental yet unsolved challenge in experimental science. Traditional tomography fails under **sparse-view and dynamic conditions**, while physics-driven reconstructions are slow and biased.  

This repository provides:
- **Synthetic Dynamic Tomography (SDT) dataset** – a physics-inspired synthetic dataset that lifts inexpensive **2D fluid simulations** into **4D (3D + time) ground-truth volumes** with physically realistic radiographs.  
- **Radiance-field baseline model** – an adaptation of **Neural Radiance Fields (NeRF)** for **time-varying 3D reconstruction** from sparse projections, without requiring volume supervision.

## Dataset

<p float="left">
  <img src="figures/sym.gif" width="45%" />
  <img src="figures/sphere.gif" width="45%" />
</p>

- **54 base dynamic sequences** of 3D volumes, each derived from a unique combination of *(g, 𝒜, a₀)* and containing multiple time steps *t*.   
- **72 radiographs per 3D volume** (one per evenly spaced angle around the object).  
- **Two object families**:  
  1. Perfectly symmetric volumes (solid-of-revolution).  
  2. Perturbed **symmetry-broken** volumes (with embedded spheres or density noise).  
  - The latter provides a harder testbed for reconstruction algorithms, ensuring models don’t rely on trivial symmetry.  

- **Rich metadata** for each sample:  
  - Initial simulation parameters *(g, 𝒜, a₀)*  
  - Time index *t*  
  - View angle *θ* for each projection  
  - Noise level / perturbation type used  
  - Link to the original 2D slice *Sₜ* (for reference only).  


## Repository Structure
```
├── dataset/ - Dataset files and loaders
├── figures/ - Figures and visualizations (for README/paper)
├── graf-main/ - External dependency or submodule (Generative Radiance Fields)
├── models/ - Model architectures and implementations
├── renderings/ - Rendered outputs and experiment results
├── gan_training.py - GAN training script (entry point for training)
└── README.md - Project documentation
```

## Acknowledgments
- Supported by the **Pazy Foundation** and the **Lynn and William Frankel Center for Computer Science**.  
- Computational resources provided by the **NegevHPC project**.  
- Our model is adapted from **[MedNeRF](https://github.com/abrilcf/mednerf)**, which pioneered the use of Neural Radiance Fields for sparse-view medical imaging. We thank the authors for making their code publicly available.  
