#!/usr/bin/env Rscript
# ============================================================================ #
# Seurat Native Stacked Violin Plot (Without CD3D)
# ============================================================================ #
# Creates stacked violin plots using Seurat's VlnPlot() with stack = TRUE.
# This version excludes CD3D gene from the original 24-gene panel.
#
# Input:  Processed Seurat object from Task #001
#         Modified gene list (23 genes, CD3D removed)
# Output: Stacked violin plot (PDF)
# Author: Generated for Issue #2
# Date:   2026-01-02
# ============================================================================ #

# ============================================================================ #
# SETUP: Load Libraries and Set Parameters
# ============================================================================ #

suppressPackageStartupMessages({
  library(Seurat)        # Single-cell RNA-seq analysis
  library(ggplot2)       # Advanced plotting
  library(tidyverse)     # Data manipulation
  library(readr)         # Read CSV files
})

set.seed(123)  # Reproducibility

# Define job ID
job_id <- "002"

# Define directories
input_path <- "../../2026-01-02_001_violin-plot-gene-expression/output"
data_path <- "../data"
plots_dir <- "../plots"

cat("============================================================================\n")
cat("Seurat Stacked Violin Plot Analysis - Job", job_id, "\n")
cat("Issue #2 - Remove CD3D from violin plot\n")
cat("============================================================================\n\n")

# ============================================================================ #
# STEP 1: Load Seurat Object
# ============================================================================ #

cat("Loading Seurat object from Task #001...\n")
pbmc <- readRDS(file.path(input_path, "pbmc3k_processed.rds"))
cat("Seurat object loaded:", ncol(pbmc), "cells x", nrow(pbmc), "genes\n\n")

# ============================================================================ #
# STEP 2: Load Modified Gene List (CD3D removed)
# ============================================================================ #

cat("Loading modified gene list (CD3D removed)...\n")
gene_df <- read_csv(file.path(data_path, "gene_list.csv"), show_col_types = FALSE)
gene_list <- gene_df$gene
available_genes <- intersect(gene_list, rownames(pbmc))
cat("Using", length(available_genes), "genes (CD3D excluded)\n")
cat("Genes:", paste(available_genes, collapse = ", "), "\n\n")

# ============================================================================ #
# STEP 3: Define Cell Type Order
# ============================================================================ #

cat("Setting cell type order...\n")

celltype_order <- c(
  "CD4 T cells",
  "CD8 T cells",
  "B cells",
  "NK cells",
  "CD14+ Monocytes",
  "FCGR3A+ Monocytes",
  "Dendritic cells",
  "Platelets"
)

cat("  Cell type order:", length(celltype_order), "cell types\n\n")

# ============================================================================ #
# STEP 4: Define Cell Type Colors
# ============================================================================ #

cat("Defining lineage-organized color palette...\n")

celltype_colors <- c(
  "CD4 T cells" = "#A8DADC",
  "CD8 T cells" = "#457B9D",
  "B cells" = "#6A4C93",
  "NK cells" = "#1D3557",
  "CD14+ Monocytes" = "#F4A261",
  "FCGR3A+ Monocytes" = "#E76F51",
  "Dendritic cells" = "#E9C46A",
  "Platelets" = "#FFB4A2"
)

cat("Color palette defined.\n\n")

# ============================================================================ #
# STEP 5: Prepare Seurat Object
# ============================================================================ #

cat("Preparing Seurat object for plotting...\n")

pbmc$celltype <- factor(pbmc$celltype, levels = celltype_order)
Idents(pbmc) <- "celltype"

cat("Cell type identities set and ordered.\n\n")

# ============================================================================ #
# STEP 6: Create Stacked Violin Plot
# ============================================================================ #

cat("Generating stacked violin plot using Seurat VlnPlot()...\n")
cat("Features:", length(available_genes), "genes\n")
cat("Cell types:", length(celltype_order), "\n\n")

p <- VlnPlot(
  pbmc,
  features = available_genes,
  stack = TRUE,
  flip = FALSE,
  sort = FALSE,
  fill.by = "ident",
  cols = celltype_colors,
  pt.size = 0,
  same.y.lims = FALSE
) +
  theme_classic() +
  theme(
    legend.position = "none",
    axis.text.x = element_blank(),
    axis.text.y = element_text(size = 12),
    axis.title.x = element_blank(),
    axis.title.y = element_blank(),
    axis.ticks = element_blank(),
    axis.line = element_blank(),
    strip.text.x = element_text(size = 10, angle = 90, hjust = 1, vjust = 0.5),
    strip.background = element_blank(),
    strip.placement = "outside",
    plot.margin = margin(5, 5, 40, 5),
    panel.spacing = unit(0, "lines")
  )

cat("Stacked violin plot created successfully.\n\n")

# ============================================================================ #
# STEP 7: Save Plot
# ============================================================================ #

output_file <- file.path(plots_dir, paste0("violin_stacked_", job_id, ".pdf"))
cat("Saving plot to:", output_file, "\n")

plot_width <- max(12, 0.5 * length(available_genes))
plot_height <- max(6, 0.5 * length(celltype_order))

cat("Plot dimensions:", plot_width, "x", plot_height, "inches\n")

ggsave(
  filename = output_file,
  plot = p,
  width = plot_width,
  height = plot_height,
  units = "in",
  dpi = 300,
  device = "pdf"
)

file_size <- file.info(output_file)$size / (1024^2)
cat("Plot saved successfully (", round(file_size, 2), "MB).\n\n")

# ============================================================================ #
# COMPLETION
# ============================================================================ #

cat("============================================================================\n")
cat("Seurat Stacked Violin Plot Analysis Complete!\n")
cat("============================================================================\n")
cat("Job ID:", job_id, "\n")
cat("Issue: #2\n\n")
cat("OUTPUT FILES:\n")
cat("  - Violin plot:", output_file, "(", round(file_size, 2), "MB )\n\n")
cat("CHANGES FROM TASK #001:\n")
cat("  - Removed: CD3D gene\n")
cat("  - Genes plotted:", length(available_genes), "(was 24)\n\n")
cat("============================================================================\n")

sessionInfo()
