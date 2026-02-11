# R/05_modeling_cv_tcga.R
source("R/00_config.R")
suppressPackageStartupMessages({
  library(caret)
})

log_msg("Running cross-validated models (TCGA)...")

tcga <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_loaded.rds"))
meta_sc <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_immune_scores.rds"))$meta_tcga

# control
ctrl <- trainControl(
  method = "repeatedcv", number = 5, repeats = 10,
  classProbs = TRUE, summaryFunction = twoClassSummary
)

# Ensure LN_status has two levels like: LN_neg, LN_pos
meta_sc <- meta_sc %>%
  mutate(LN_status = factor(LN_status, levels = c("LN_neg","LN_pos")))

# Example models (edit features to match your exact objects)
cv_imm <- train(
  LN_status ~ MHC2_z + CD4mem_z,
  data = meta_sc, method = "glm", family = binomial,
  trControl = ctrl, metric = "ROC"
)

cv_T <- train(
  LN_status ~ T_stage_z,  # or your T_z column
  data = meta_sc, method = "glm", family = binomial,
  trControl = ctrl, metric = "ROC"
)

cv_Timm <- train(
  LN_status ~ T_stage_z + MHC2_z + CD4mem_z,
  data = meta_sc, method = "glm", family = binomial,
  trControl = ctrl, metric = "ROC"
)

saveRDS(list(cv_imm=cv_imm, cv_T=cv_T, cv_Timm=cv_Timm),
        file.path(DIR_DATA_PROCESSED, "tcga_models_cv.rds"))

log_msg("Saved tcga_models_cv.rds")