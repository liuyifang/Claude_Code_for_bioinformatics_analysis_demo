# Task #001: Stacked Violin Plot for PBMC Gene Expression

**Issue:** #1
**Date:** 2026-01-02
**Status:** COMPLETED
**Completed:** 2026-01-02 16:52:00

## Overview

Create a publication-quality stacked violin plot showing gene expression patterns across PBMC cell types using the Mol Ther style (Seurat VlnPlot with stack=TRUE).

## Objectives

1. Download and preprocess PBMC3k public dataset (~2,700 cells)
2. Annotate 8 cell types using canonical marker genes
3. Create stacked violin plot for 24 marker genes
4. Export publication-quality figure (300 DPI PDF)

## Input Data

- **Dataset**: PBMC3k (10X Genomics)
- **Source**: SeuratData R package
- **Cells**: ~2,700 peripheral blood mononuclear cells
- **Species**: Human

## Methods

### Cell Type Annotation (8 types)

#### Lymphoid Cells (Cool tones - Blue/Purple)
| Cell Type | Color | Hex | Markers |
|-----------|-------|-----|---------|
| CD4 T cells | Soft cyan | #A8DADC | CD3D, CD4, IL7R |
| CD8 T cells | Medium slate blue | #457B9D | CD3D, CD8A |
| B cells | Deep purple | #6A4C93 | MS4A1, CD79A |
| NK cells | Navy blue | #1D3557 | GNLY, NKG7 |

#### Myeloid Cells (Warm tones - Amber/Terracotta)
| Cell Type | Color | Hex | Markers |
|-----------|-------|-----|---------|
| CD14+ Monocytes | Warm amber | #F4A261 | CD14, LYZ |
| FCGR3A+ Monocytes | Terracotta | #E76F51 | FCGR3A, MS4A7 |
| Dendritic cells | Golden yellow | #E9C46A | FCER1A, CST3 |

#### Other
| Cell Type | Color | Hex | Markers |
|-----------|-------|-----|---------|
| Platelets | Soft peachy pink | #FFB4A2 | PPBP, PF4 |

### Marker Genes (24 genes)

- T cell: CD3D, CD3E, CD4, CD8A, IL7R, CCR7
- B cell: MS4A1, CD79A, CD79B, CD19
- Monocyte: CD14, LYZ, FCGR3A, MS4A7, S100A8, S100A9
- NK cell: GNLY, NKG7, KLRD1, NCAM1
- Dendritic cell: FCER1A, CST3
- Platelet: PPBP, PF4

## Directory Structure

```
2026-01-02_001_violin-plot-gene-expression/
├── README.md
├── .gitignore
├── code/
│   ├── 00_prepare_pbmc_data.R
│   ├── 00_prepare_pbmc_data.log
│   ├── 01_stacked_violin_plot.R
│   └── 01_stacked_violin_plot.log
├── data/
│   └── gene_list.csv
├── output/
│   └── pbmc3k_processed.rds
└── plots/
    └── violin_stacked_001.pdf
```

## Setup

### Required R Packages

```r
install.packages(c("Seurat", "SeuratData", "ggplot2", "tidyverse", "readr"))
library(SeuratData)
InstallData("pbmc3k")
```

## Execution

**IMPORTANT: Always run scripts with log file generation!**

```bash
cd 2026-01-02_001_violin-plot-gene-expression/code
Rscript 00_prepare_pbmc_data.R 2>&1 | tee 00_prepare_pbmc_data.log
Rscript 01_stacked_violin_plot.R 2>&1 | tee 01_stacked_violin_plot.log
```

## Results

**Analysis Completed:** 2026-01-02 16:52:00
**Status:** All validations passed

### Cell Type Distribution (2,638 cells after QC)

| Cell Type | Count | Percentage |
|-----------|-------|------------|
| CD4 T cells | 1,160 | 43.97% |
| CD14+ Monocytes | 481 | 18.23% |
| B cells | 344 | 13.04% |
| CD8 T cells | 291 | 11.03% |
| FCGR3A+ Monocytes | 162 | 6.14% |
| NK cells | 155 | 5.88% |
| Dendritic cells | 32 | 1.21% |
| Platelets | 13 | 0.49% |

### Output Files

| File | Size | Description |
|------|------|-------------|
| `output/pbmc3k_processed.rds` | 273 MB | Processed Seurat object |
| `plots/violin_stacked_001.pdf` | 601 KB | Stacked violin plot (Mol Ther style) |

### Plot Specifications

- **Method**: Seurat::VlnPlot() with stack = TRUE
- **Layout**: Genes on x-axis, cell types on y-axis
- **Dimensions**: 12 x 6 inches
- **Resolution**: 300 DPI (publication quality)
- **Style**: Mol Ther style with lineage-organized colors

## TODO

- [x] Create data preparation script (00_prepare_pbmc_data.R)
- [x] Create gene list CSV file (data/gene_list.csv)
- [x] Create violin plot script (01_stacked_violin_plot.R)
- [x] Run data preparation and verify output
- [x] Run violin plot script and verify figure
- [x] Document final results

## References

- [Seurat VlnPlot Documentation](https://satijalab.org/seurat/reference/vlnplot)
- [PBMC3k Dataset](https://satijalab.org/seurat/articles/pbmc3k_tutorial)
