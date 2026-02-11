# R/07_prepare_cmap_lists.R
source("R/00_config.R")

log_msg("Preparing CMap gene lists (effect-size filtered)...")

deg <- readRDS(file.path(DIR_DATA_PROCESSED, "tcga_degs_immune.rds"))

# If your DEG table rownames are gene symbols, use rownames; else use deg$Gene
if (!"Gene" %in% colnames(deg)) deg$Gene <- rownames(deg)

# Effect-size filtered lists (adjust thresholds to your chosen criteria)
up <- deg %>%
  filter(logFC > 0.5) %>%
  arrange(desc(logFC)) %>%
  slice_head(n = 150) %>%
  pull(Gene) %>% unique()

down <- deg %>%
  filter(logFC < -0.5) %>%
  arrange(logFC) %>%
  slice_head(n = 150) %>%
  pull(Gene) %>% unique()

dir.create(file.path(DIR_DATA_PROCESSED, "cmap"), showWarnings = FALSE)

writeLines(up, file.path(DIR_DATA_PROCESSED, "cmap", "CMap_UP_ImmuneHigh_vs_Low.txt"))
writeLines(down, file.path(DIR_DATA_PROCESSED, "cmap", "CMap_DOWN_ImmuneHigh_vs_Low.txt"))

log_msg("Saved CMap gene lists")