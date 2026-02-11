# R/02_load_data_metabric.R
source("R/00_config.R")

log_msg("Loading METABRIC processed data...")

met_expr_file <- file.path(DIR_DATA_PROCESSED, "metabric_expr_tnbc.rds")
met_meta_file <- file.path(DIR_DATA_PROCESSED, "metabric_meta_tnbc.rds")

stopifnot(file.exists(met_expr_file), file.exists(met_meta_file))

expr_metabric <- readRDS(met_expr_file)
meta_metabric <- readRDS(met_meta_file)

log_msg("METABRIC expr dim:", paste(dim(expr_metabric), collapse=" x "))
log_msg("METABRIC meta n:", nrow(meta_metabric))

saveRDS(list(expr_metabric = expr_metabric, meta_metabric = meta_metabric),
        file.path(DIR_DATA_PROCESSED, "metabric_loaded.rds"))