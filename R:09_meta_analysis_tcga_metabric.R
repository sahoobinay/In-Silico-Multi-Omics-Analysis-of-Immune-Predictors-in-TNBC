# R/09_meta_analysis_tcga_metabric.R
source("R/00_config.R")
suppressPackageStartupMessages({
  library(metafor)
})

log_msg("Running meta-analysis (TCGA + METABRIC)...")

# You should have already computed per-cohort effect sizes.
# Here is a placeholder template.
# Replace yi/sei with your computed values for MHC2, IFNG, CD4mem, etc.

effects <- tibble::tribble(
  ~feature, ~cohort,    ~yi,    ~sei,
  "CIS",    "TCGA",     0.10,   0.12,
  "CIS",    "METABRIC", 0.08,   0.11
)

meta_out <- effects %>%
  group_by(feature) %>%
  group_modify(~{
    fit <- rma(yi = .x$yi, sei = .x$sei, method = "REML")
    tibble(
      pooled = as.numeric(fit$b),
      ci_lb  = fit$ci.lb,
      ci_ub  = fit$ci.ub,
      pval   = fit$pval
    )
  })

write.csv(meta_out, file.path(DIR_TABLES, "Meta_analysis_results.csv"), row.names = FALSE)
log_msg("Saved meta-analysis table")