#!/usr/bin/env Rscript
# Script: 00_prepare_pbmc_data.R
# Task: #001 - Prepare PBMC3k data for violin plot visualization
# Date: 2026-01-02
# Issue: https://github.com/liuyifang/Claude_Code_for_bioinformatics_analysis_demo/issues/1

# Set seed for reproducibility
set.seed(123)

# Load libraries
message("Loading libraries...")
suppressPackageStartupMessages({
  library(Seurat)
  library(SeuratData)
  library(ggplot2)
  library(tidyverse)
})

# Define paths
output_path <- "../output/"
plot_path <- "../plots/"

# Create directories if they don't exist
dir.create(output_path, showWarnings = FALSE, recursive = TRUE)
dir.create(plot_path, showWarnings = FALSE, recursive = TRUE)

# Load PBMC3k dataset
message("Loading PBMC3k dataset from SeuratData...")
data("pbmc3k")

# Update Seurat object for version compatibility
message("Updating Seurat object...")
pbmc <- UpdateSeuratObject(pbmc3k)

# Show initial dimensions
message(sprintf("Initial dimensions: %d genes x %d cells", nrow(pbmc), ncol(pbmc)))

# QC metrics
message("Calculating QC metrics...")
pbmc[["percent.mt"]] <- PercentageFeatureSet(pbmc, pattern = "^MT-")

# QC filtering
message("Applying QC filters (200-2500 genes, <5% MT)...")
pbmc <- subset(pbmc,
               subset = nFeature_RNA > 200 &
                        nFeature_RNA < 2500 &
                        percent.mt < 5)

message(sprintf("After QC: %d genes x %d cells", nrow(pbmc), ncol(pbmc)))

# Normalization
message("Normalizing data...")
pbmc <- NormalizeData(pbmc, normalization.method = "LogNormalize", scale.factor = 10000)

# Find variable features
message("Finding variable features...")
pbmc <- FindVariableFeatures(pbmc, selection.method = "vst", nfeatures = 2000)

# Scale data
message("Scaling data...")
all.genes <- rownames(pbmc)
pbmc <- ScaleData(pbmc, features = all.genes)

# PCA
message("Running PCA...")
pbmc <- RunPCA(pbmc, features = VariableFeatures(object = pbmc), npcs = 30)

# Find neighbors and clusters
message("Finding neighbors and clustering...")
pbmc <- FindNeighbors(pbmc, dims = 1:10)
pbmc <- FindClusters(pbmc, resolution = 0.5)

# UMAP
message("Running UMAP...")
pbmc <- RunUMAP(pbmc, dims = 1:10)

# Cell type annotation based on known cluster markers for PBMC3k
message("Annotating cell types...")
cluster_annotations <- c(
  "0" = "CD4 T cells",
  "1" = "CD14+ Monocytes",
  "2" = "CD4 T cells",
  "3" = "B cells",
  "4" = "CD8 T cells",
  "5" = "FCGR3A+ Monocytes",
  "6" = "NK cells",
  "7" = "Dendritic cells",
  "8" = "Platelets"
)

# Apply annotations - use unname() for Seurat 5 compatibility
pbmc$celltype <- unname(cluster_annotations[as.character(Idents(pbmc))])

# Set cell type order (organized by lineage)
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

pbmc$celltype <- factor(pbmc$celltype, levels = celltype_order)

# Set celltype as active identity
Idents(pbmc) <- "celltype"

# Print cell type counts
message("\nCell type distribution:")
print(table(pbmc$celltype))

# Save processed object
output_file <- file.path(output_path, "pbmc3k_processed.rds")
message(sprintf("\nSaving processed Seurat object to %s...", output_file))
saveRDS(pbmc, file = output_file)

# Print session info
message("\n--- Session Info ---")
sessionInfo()

message("\nScript completed successfully.")
