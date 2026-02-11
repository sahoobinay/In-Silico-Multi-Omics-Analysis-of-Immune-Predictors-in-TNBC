# R/04_pathway_scores_gsva_hallmark.R
source("R/00_config.R")
suppressPackageStartupMessages({
  library(GSVA)
  library(msigdbr)
})

log_msg("Computing ssGSEA pathway bottleneck scores (MAPK, NFkB)...")

tcga <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_loaded.rds"))
expr_tcga <- tcga$expr_tcga

hallmark <- msigdbr(species = "Homo sapiens", category = "H")
gs_list <- split(hallmark$gene_symbol, hallmark$gs_name)

gs_keep <- c("HALLMARK_KRAS_SIGNALING_UP", "HALLMARK_TNFA_SIGNALING_VIA_NFKB")
stopifnot(all(gs_keep %in% names(gs_list)))

# New GSVA API: param objects
param <- GSVA::ssgseaParam(exprData = as.matrix(expr_tcga), geneSets = gs_list[gs_keep])
gsva_scores <- GSVA::gsva(param)  # returns pathways x samples matrix

pathway_df <- as.data.frame(t(gsva_scores)) %>%
  tibble::rownames_to_column("SAMPLE_ID") %>%
  rename(
    MAPK_score = HALLMARK_KRAS_SIGNALING_UP,
    NFKB_score = HALLMARK_TNFA_SIGNALING_VIA_NFKB
  )

saveRDS(pathway_df, file.path(DIR_DATA_PROCESSED, "tcga_pathway_scores.rds"))
log_msg("Saved tcga_pathway_scores.rds")