# R/99_run_all.R
source("R/00_config.R")

scripts <- c(
  "R/01_load_data_tcga.R",
  "R/02_load_data_metabric.R",
  "R/03_immune_scores_xcell_mhc2_cis.R",
  "R/04_pathway_scores_gsva_hallmark.R",
  "R/05_modeling_cv_tcga.R",
  "R/06_deg_limma_immune_stratified.R",
  "R/07_prepare_cmap_lists.R",
  "R/08_lincs_in_silico_inhibition.R",
  "R/09_meta_analysis_tcga_metabric.R",
  "R/10_make_figures.R"
)

for (s in scripts) {
  log_msg("Running:", s)
  source(s)
}
log_msg("DONE.")