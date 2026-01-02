#!/usr/bin/env Rscript
# ============================================================================ #
# Seurat Native Stacked Violin Plot (Mol Ther Style)
# ============================================================================ #
# Creates stacked violin plots using Seurat's VlnPlot() with stack = TRUE.
# Based on reference from Mol Ther (IF=12.4/Q1) publication.
# This approach produces horizontal violins colored by cell type.
#
# Input:  Processed Seurat object (PBMC3k)
#         Gene list (24 developmental markers)
# Output: Stacked violin plot (PDF only)
# Reference: 健明公众号 - Mol Ther同款堆叠小提琴图
# Author: Generated for Issue #1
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
job_id <- "001"

# Define directories
input_path <- "../output"
data_path <- "../data"
plots_dir <- "../plots"

cat("============================================================================\n")
cat("Seurat Stacked Violin Plot Analysis - Job", job_id, "\n")
cat("Issue #1 - Mol Ther style stacked violin plot\n")
cat("============================================================================\n\n")

# ============================================================================ #
# CLEANUP: Remove Previous Outputs
# ============================================================================ #

cat("Cleaning previous outputs...\n")
unlink(file.path(plots_dir, paste0("violin_stacked_", job_id, ".pdf")))
cat("Cleanup complete.\n\n")

# ============================================================================ #
# STEP 1: Load Seurat Object
# ============================================================================ #

cat("Loading Seurat object...\n")
pbmc <- readRDS(file.path(input_path, "pbmc3k_processed.rds"))
cat("Seurat object loaded:", ncol(pbmc), "cells x", nrow(pbmc), "genes\n\n")

# ============================================================================ #
# STEP 2: Load Gene List
# ============================================================================ #

cat("Loading gene list...\n")
gene_df <- read_csv(file.path(data_path, "gene_list.csv"), show_col_types = FALSE)
gene_list <- gene_df$gene
available_genes <- intersect(gene_list, rownames(pbmc))
cat("Using", length(available_genes), "genes\n\n")

# ============================================================================ #
# STEP 3: Define Cell Type Order
# ============================================================================ #

cat("Setting cell type order...\n")

# Define cell type order (organized by lineage)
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

# Define color palette (lineage-organized)
# Lymphoid: Cool tones (Blue/Purple)
# Myeloid: Warm tones (Amber/Terracotta)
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

# Set cell type order
pbmc$celltype <- factor(pbmc$celltype, levels = celltype_order)
Idents(pbmc) <- "celltype"

cat("Cell type identities set and ordered.\n\n")

# ============================================================================ #
# STEP 6: Create Stacked Violin Plot
# ============================================================================ #

cat("Generating stacked violin plot using Seurat VlnPlot()...\n")
cat("Features:", length(available_genes), "genes\n")
cat("Cell types:", length(celltype_order), "\n\n")

# Create stacked violin plot
# stack = TRUE: Creates stacked layout
# flip = FALSE: Genes on x-axis (bottom), cell types on y-axis (left)
# sort = FALSE: Keep specified order (don't re-sort)
# fill.by = "ident": Fill violins by cell type identity
# cols = celltype_colors: Apply cell type color palette

p <- VlnPlot(
  pbmc,
  features = available_genes,
  stack = TRUE,           # Create stacked layout (Mol Ther style)
  flip = FALSE,           # Keep default orientation (genes bottom, celltypes left)
  sort = FALSE,           # Keep specified order, don't re-sort
  fill.by = "ident",      # Fill violins by cell type identity
  cols = celltype_colors, # Apply cell type colors
  pt.size = 0,            # Hide individual points (too many cells)
  same.y.lims = FALSE     # Allow different y-axis limits for each gene
) +
  theme_classic() +
  theme(
    legend.position = "none",                     # Hide legend
    axis.text.x = element_blank(),                # Hide expression value numbers
    axis.text.y = element_text(size = 12),        # Cell type labels on left (larger)
    axis.title.x = element_blank(),               # Remove x-axis title
    axis.title.y = element_blank(),               # Remove y-axis title
    axis.ticks = element_blank(),                 # Hide all axis ticks
    axis.line = element_blank(),                  # Hide axis lines
    strip.text.x = element_text(size = 10, angle = 90, hjust = 1, vjust = 0.5),  # Gene names
    strip.background = element_blank(),           # Hide strip background
    strip.placement = "outside",                  # Place strips outside plot
    plot.margin = margin(5, 5, 40, 5),           # Extra margin at bottom for rotated gene names
    panel.spacing = unit(0, "lines")              # No spacing between panels
  )

cat("Stacked violin plot created successfully.\n\n")

# ============================================================================ #
# STEP 7: Save Plot
# ============================================================================ #

output_file <- file.path(plots_dir, paste0("violin_stacked_", job_id, ".pdf"))
cat("Saving plot to:", output_file, "\n")

# Calculate dimensions based on number of genes
# Wide format for many genes
plot_width <- max(12, 0.5 * length(available_genes))
plot_height <- max(6, 0.5 * length(celltype_order))

cat("Plot dimensions:", plot_width, "x", plot_height, "inches\n")

ggsave(
  filename = output_file,
  plot = p,
  width = plot_width,
  height = plot_height,
  units = "in",
  dpi = 300,          # Publication quality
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
cat("Issue: #1\n\n")
cat("OUTPUT FILES:\n")
cat("  - Violin plot (Seurat stack):", output_file, "(", round(file_size, 2), "MB )\n\n")
cat("PLOT INFO:\n")
cat("  - Genes plotted:", length(available_genes), "\n")
cat("  - Cell types:", length(celltype_order), "\n")
cat("  - Color palette: Lineage-organized (Lymphoid=cool, Myeloid=warm)\n")
cat("  - Method: Seurat::VlnPlot() with stack = TRUE (Mol Ther style)\n")
cat("  - Layout: Genes on x-axis, cell types on y-axis, violins horizontal\n")
cat("============================================================================\n")

sessionInfo()
