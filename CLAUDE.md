# Bioinformatics Analysis Project - Claude Code Instructions

## Project Overview

This is a single-cell RNA-seq bioinformatics analysis project. The project uses a structured folder organization where each analysis task is stored in a dated folder with a sequential ID.

## Folder Naming Convention

Analysis folders follow this pattern:
```
YYYY-MM-DD_###_descriptive-task-name
```

- `YYYY-MM-DD`: Date of task creation
- `###`: Sequential task ID (001, 002, 003, etc.)
- `descriptive-task-name`: Hyphen-separated description

Example: `2025-01-02_001_violin-plot-gene-expression`

## Standard Folder Structure

Each analysis folder contains:
```
YYYY-MM-DD_###_task-name/
├── README.md          # Task documentation
├── code/              # Analysis scripts
│   ├── 00_*.R         # Data preparation
│   ├── 01_*.R         # Main analysis
│   └── *.log          # Execution logs
├── data/              # Input data (or symlinks)
├── output/            # Analysis outputs (.rds, .h5ad, etc.)
└── plots/             # Generated figures
```

## Code Organization Standards

### Script Naming
- Use numbered prefixes: `00_`, `01_`, `02_`, etc.
- Include task ID in output files: `*_001.pdf`, `*_001.rds`
- Use descriptive, hyphen-separated names

### R Script Template
```r
#!/usr/bin/env Rscript
# Script: XX_script_name.R
# Task: #XXX - Task description
# Date: YYYY-MM-DD
# Author: [Name]

# Set seed for reproducibility
set.seed(123)

# Load libraries
library(Seurat)
library(ggplot2)
library(tidyverse)

# Define paths
input_path <- "../data/"
output_path <- "../output/"
plot_path <- "../plots/"

# [Analysis code here]

# Log completion
message("Script completed successfully.")
```

### Python Script Template
```python
#!/usr/bin/env python3
"""
Script: XX_script_name.py
Task: #XXX - Task description
Date: YYYY-MM-DD
Author: [Name]
"""

import scanpy as sc
import numpy as np
import pandas as pd

# Set seed for reproducibility
np.random.seed(123)

# Define paths
input_path = "../data/"
output_path = "../output/"
plot_path = "../plots/"

# [Analysis code here]

print("Script completed successfully.")
```

## README Documentation Template

Each task folder should have a README.md with:

```markdown
# Task #XXX: Task Title

**Issue:** #XXX
**Date:** YYYY-MM-DD
**Status:** IN PROGRESS / COMPLETED
**Completed:** YYYY-MM-DD HH:MM:SS (if completed)

## Overview
Brief description of what this analysis does.

## Objectives
1. First objective
2. Second objective

## Input Data
- **File**: path/to/input.rds
- **Description**: Description of input data
- **Dimensions**: X cells x Y genes

## Methods
Description of analytical methods used.

## Directory Structure
[Tree structure of the folder]

## Setup
Required packages and installation instructions.

## Execution
**IMPORTANT: Always run scripts with log file generation!**
```bash
cd code
Rscript 00_script.R 2>&1 | tee 00_script.log
Rscript 01_script.R 2>&1 | tee 01_script.log
```

## Results
Summary of results and output files.

## References
Links to related analyses or papers.
```

## Quality Standards

### Figures
- **Resolution**: 300 DPI for publication
- **Format**: PDF for vector graphics, PNG for raster
- **Size**: Appropriate for journal requirements
- **Colors**: Use colorblind-friendly palettes

### Code
- Comment complex logic
- Use meaningful variable names
- Include error handling
- Log important steps

## Creating New Tasks

Use Claude Code's `/create` skill:
```
/create <id> <description>
# Example: /create 002 umap-clustering
# Creates: YYYY-MM-DD_002_umap-clustering/ with standard structure (code/, data/, output/, plots/)
```

## Git Workflow

### What to Track
- All `.R`, `.py`, `.sh` scripts
- All `.log` execution logs
- All `.md` documentation
- Small `.csv` data files
- Configuration files

### What NOT to Track
- Large data files (`.rds`, `.h5ad`)
- Raw data in `rawData/`
- Output files in `output/`
- Reference materials in `ref_*/`

### Commit Messages
Use conventional commit format:
```
feat: Add violin plot analysis (#001)
fix: Correct cell type annotations (#002)
docs: Update README with results (#003)
```

## Common Analysis Workflows

### Single-cell RNA-seq (Seurat)
1. Load data
2. QC and filtering
3. Normalization
4. Variable features
5. Scaling
6. PCA
7. Clustering
8. UMAP
9. Cell type annotation
10. Visualization

### Visualization Types
- **VlnPlot**: Gene expression by cluster
- **FeaturePlot**: Gene expression on UMAP
- **DotPlot**: Multiple genes across clusters
- **Heatmap**: Expression patterns

## Script Execution with Log Files

**IMPORTANT: Always generate log files when running scripts!**

Log files are essential for:
- Tracking execution progress and timing
- Debugging errors and warnings
- Reproducibility documentation
- Recording sessionInfo() output

### Running R Scripts
```bash
cd YYYY-MM-DD_###_task-name/code
Rscript 00_prepare_data.R 2>&1 | tee 00_prepare_data.log
Rscript 01_analysis.R 2>&1 | tee 01_analysis.log
```

### Running Python Scripts
```bash
cd YYYY-MM-DD_###_task-name/code
python 00_prepare_data.py 2>&1 | tee 00_prepare_data.log
python 01_analysis.py 2>&1 | tee 01_analysis.log
```

### Log File Naming Convention
- Log files should have the same name as the script with `.log` extension
- Example: `01_stacked_violin_plot.R` → `01_stacked_violin_plot.log`

## Helpful Commands

### Check job status on HPC
```bash
squeue -u $USER
```

### Monitor memory usage
```bash
htop
```

## Contact

For questions about this project structure or Claude Code integration, refer to the project documentation.
