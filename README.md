# Ding_2025

MATLAB code to reproduce the figures and statistics in:

> Ding X, Vogler NW, Tobin M, Garami L, Lesicko AMH, Wood KC, Geffen MN (2026). The Role of Inhibitory Neurons in Deviance Sound Detection in Regular and Random Statistical Contexts. *Journal of Neuroscience*, e0827252026. https://doi.org/10.1523/JNEUROSCI.0827-25.2026

The data are on Dryad: [DOI to be added]. The Dryad README describes every data file and variable.

## Requirements

- MATLAB R2023a or later
- Statistics and Machine Learning Toolbox
- [`shadedErrorBar`](https://www.mathworks.com/matlabcentral/fileexchange/26311-raacampbell-shadederrorbar) (MATLAB File Exchange), on the MATLAB path

## Setup

1. Clone this repository.
2. Download the `Data` folder from Dryad and place it next to the `Code` folder:

   ```
   Ding_2025/
   ├── Code/
   └── Data/
   ```

3. In MATLAB, from the `Ding_2025` folder, run:

   ```matlab
   addpath(genpath('Code')); addpath(genpath('Data'));
   initPrefs    % stores the Data and Figures paths as MATLAB preferences
   ```

Run all scripts from the `Ding_2025` folder; file paths assume this layout.

## Contents

| Folder | Purpose |
|---|---|
| `Code/Plotting/FigureN/` | Functions that draw the panels of Figure N. `Figure1.m` and `Figure2.m` are example entry-point scripts. |
| `Code/Plotting/SupplementaryFigure9/` | Context effects by mouse line (published Supplementary Fig. S4). |
| `Code/Analysis/FigureN/` | Statistics reported for Figure N (repeated-measures ANOVA, t-tests, ANOVA on decoding accuracy). |
| `Code/Analysis/ReviewerAnalyses/` | Linear mixed-effects models and permutation tests added in revision (Supplementary Table S1). |
| `Code/Utils/` | Path setup and figure formatting. |

Some file and folder names (`Figure4_*`, `Figure5_stats.m` in `Figure7/`, `SupplementaryFigure9`) follow the figure numbering of an earlier draft. The Dryad README gives the mapping to the published figures.

## Scope

This repository starts from the processed data on Dryad (trial-averaged responses, neuron groups, decoding results). Code for preprocessing the raw imaging and electrophysiology recordings is not included; it is available from the corresponding author on request.

## License and contact

MIT License (see `LICENSE`). Contact: Maria N. Geffen, University of Pennsylvania.
