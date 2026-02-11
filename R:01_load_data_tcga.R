# R/01_load_data_tcga.R
source("R/00_config.R")

log_msg("Loading TCGA processed data...")

tcga_expr_file <- file.path(DIR_DATA_PROCESSED, "tcga_expr_tnbc.rds")
tcga_meta_file <- file.path(DIR_DATA_PROCESSED, "tcga_meta_tnbc.rds")

stopifnot(file.exists(tcga_expr_file), file.exists(tcga_meta_file))

expr_tcga <- readRDS(tcga_expr_file)
meta_tcga <- readRDS(tcga_meta_file)

log_msg("TCGA expr dim:", paste(dim(expr_tcga), collapse=" x "))
log_msg("TCGA meta n:", nrow(meta_tcga))

saveRDS(list(expr_tcga = expr_tcga, meta_tcga = meta_tcga),
        file.path(DIR_DATA_PROCESSED, "tcga_loaded.rds"))