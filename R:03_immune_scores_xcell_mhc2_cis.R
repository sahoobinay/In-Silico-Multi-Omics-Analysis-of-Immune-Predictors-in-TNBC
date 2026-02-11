# R/03_immune_scores_xcell_mhc2_cis.R
source("R/00_config.R")
suppressPackageStartupMessages({
  library(xCell)
})

log_msg("Computing immune scores (MHC2, xCell CD4mem, CIS)...")

tcga <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_loaded.rds"))
expr_tcga <- tcga$expr_tcga
meta_tcga <- tcga$meta_tcga

# ---- MHC-II gene list (edit if you used a different set)
mhc2_genes <- c("HLA-DRA","HLA-DRB1","HLA-DPA1","HLA-DPB1","CIITA")

# Ensure gene symbols exist
mhc2_genes <- intersect(mhc2_genes, rownames(expr_tcga))
stopifnot(length(mhc2_genes) >= 3)

# MHC2 score per sample
MHC2 <- scale(colMeans(expr_tcga[mhc2_genes, , drop = FALSE], na.rm = TRUE))[,1]

# xCell (expects genes x samples)
xcell_raw <- xCellAnalysis(expr_tcga)
CD4mem <- scale(as.numeric(xcell_raw["CD4+ memory T-cells", ]))[,1]

# Align to metadata using SAMPLE_ID column in your meta
stopifnot(all(colnames(expr_tcga) %in% meta_tcga$SAMPLE_ID))

meta_tcga2 <- meta_tcga %>%
  arrange(match(SAMPLE_ID, colnames(expr_tcga))) %>%
  mutate(
    MHC2_z = as.numeric(MHC2),
    CD4mem_z = as.numeric(CD4mem),
    CIS = as.numeric(scale((MHC2_z + CD4mem_z) / 2))[,1],
    immune_group = ifelse(CIS >= median(CIS, na.rm = TRUE), "Immune_High", "Immune_Low")
  )

saveRDS(list(meta_tcga = meta_tcga2, xcell_raw = xcell_raw),
        file.path(DIR_DATA_PROCESSED, "tcga_immune_scores.rds"))

log_msg("Saved tcga_immune_scores.rds")