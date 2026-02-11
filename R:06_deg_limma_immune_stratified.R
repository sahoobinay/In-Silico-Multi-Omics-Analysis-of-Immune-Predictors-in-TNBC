# R/06_deg_limma_immune_stratified.R
source("R/00_config.R")
suppressPackageStartupMessages({
  library(limma)
})

log_msg("Running immune-stratified limma DE: expression ~ T_stage + immune_group")

tcga <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_loaded.rds"))
expr_tcga <- tcga$expr_tcga
meta_sc <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_immune_scores.rds"))$meta_tcga

# Align expression columns to metadata order
meta_sc <- meta_sc %>% arrange(match(SAMPLE_ID, colnames(expr_tcga)))
stopifnot(identical(meta_sc$SAMPLE_ID, colnames(expr_tcga)))

# Design matrix
# Use your exact covariate column names:
design <- model.matrix(~ T_stage + immune_group, data = meta_sc)

fit <- lmFit(expr_tcga, design)
fit <- eBayes(fit)

coef_name <- grep("immune_group", colnames(design), value = TRUE)[1]
deg <- topTable(fit, coef = coef_name, number = Inf, adjust.method = "BH")

saveRDS(deg, file.path(DIR_DATA_PROCESSED, "tcga_degs_immune.rds"))
write.csv(deg, file.path(DIR_TABLES, "DEG_ImmuneStratified_limma.csv"), row.names = TRUE)

log_msg("Saved tcga_degs_immune.rds and DEG table")