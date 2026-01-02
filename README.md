# Claude Code for Bioinformatics Analysis Demo

A demonstration project showcasing how to use [Claude Code](https://claude.com/claude-code) for single-cell RNA-seq bioinformatics analysis workflows.

## Overview

This repository demonstrates a structured approach to organizing bioinformatics analysis projects when working with Claude Code. It includes:

- **Project organization**: Standardized folder structure for reproducible analyses
- **Task management**: Date-based task folders with sequential IDs
- **Documentation standards**: README templates for each analysis task
- **Code templates**: R, Python, and HPC submission scripts
- **Claude Code integration**: CLAUDE.md configuration for AI-assisted analysis

## Project Structure

```
Claude_Code_for_bioinformatics_analysis_demo/
├── CLAUDE.md                     # Claude Code project instructions
└── YYYY-MM-DD_###_task-name/     # Analysis task folders
    ├── README.md                 # Task documentation
    ├── code/                     # Analysis scripts
    ├── data/                     # Input data
    ├── output/                   # Analysis outputs
    └── plots/                    # Generated figures
```

## Demo Analysis

This repository includes a working demo analysis using the public PBMC3k dataset:

**Task**: `2025-01-02_001_violin-plot-gene-expression`
- Downloads and processes PBMC3k single-cell RNA-seq data (~2,700 cells)
- Creates publication-quality stacked violin plots
- Demonstrates Claude Code workflow for bioinformatics

## Getting Started

### Prerequisites

- R >= 4.0
- Required R packages:
  ```r
  install.packages(c("Seurat", "SeuratData", "ggplot2", "tidyverse", "readr"))
  SeuratData::InstallData("pbmc3k")
  ```

### Running the Demo

1. Clone this repository:
   ```bash
   git clone https://github.com/liuyifang/Claude_Code_for_bioinformatics_analysis_demo.git
   cd Claude_Code_for_bioinformatics_analysis_demo
   ```

2. Navigate to the demo task:
   ```bash
   cd 2025-01-02_001_violin-plot-gene-expression
   ```

3. Run data preparation:
   ```bash
   Rscript code/00_prepare_pbmc_data.R
   ```

4. Generate violin plots:
   ```bash
   Rscript code/01_stacked_violin_plot.R
   ```

### Creating New Analyses

Use Claude Code's `/create` skill to create new analysis folders:
```
/create 002 my-new-analysis
# Creates: YYYY-MM-DD_002_my-new-analysis/ with standard structure
```

## Workflow with Claude Code

1. **Setup**: Clone repo and install Claude Code
2. **New Task**: Use `/create` skill to create analysis folder with standard structure
3. **Analysis**: Use Claude Code to help write and debug R/Python scripts
4. **Documentation**: Claude Code helps generate README documentation
5. **Version Control**: Commit and push changes with Claude Code assistance

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Author

Created for demonstrating Claude Code bioinformatics workflows.
