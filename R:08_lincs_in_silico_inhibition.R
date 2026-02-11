# R/08_lincs_in_silico_inhibition.R
source("R/00_config.R")
suppressPackageStartupMessages({
  library(readr)
  library(stringr)
  library(ggplot2)
})

log_msg("Summarizing LINCS reversers (MEK + IKKβ bottlenecks)...")

lincs_file <- file.path(DIR_DATA_PROCESSED, "lincs_reversers.tsv")
stopifnot(file.exists(lincs_file))

lincs <- read_tsv(lincs_file, show_col_types = FALSE)
colnames(lincs) <- make.names(colnames(lincs))

stopifnot("Perturbagen" %in% colnames(lincs))
stopifnot("z.score..down." %in% colnames(lincs))

moa_map <- tibble::tribble(
  ~Perturbagen,   ~MOA_group,
  "selumetinib",  "MEK inhibitor",
  "PD-0325901",   "MEK inhibitor",
  "cobimetinib",  "MEK inhibitor",
  "BMS-345541",   "IKKβ inhibitor",
  "gefitinib",    "Other"
) %>%
  mutate(Perturbagen_clean = str_to_lower(str_replace_all(Perturbagen, "_", "-")))

lincs2 <- lincs %>%
  mutate(Perturbagen_clean = str_to_lower(str_replace_all(Perturbagen, "_", "-"))) %>%
  left_join(moa_map %>% select(Perturbagen_clean, MOA_group), by = "Perturbagen_clean") %>%
  mutate(MOA_group = ifelse(is.na(MOA_group), "Other", MOA_group)) %>%
  filter(Perturbagen_clean %in% moa_map$Perturbagen_clean)

lincs_sum <- lincs2 %>%
  group_by(MOA_group, Perturbagen_clean) %>%
  summarise(
    drug = first(Perturbagen),
    mean_z_down = mean(z.score..down., na.rm = TRUE),
    min_z_down  = min(z.score..down., na.rm = TRUE),
    max_z_down  = max(z.score..down., na.rm = TRUE),
    n_contexts  = dplyr::n(),
    .groups = "drop"
  ) %>%
  group_by(MOA_group) %>%
  arrange(mean_z_down, .by_group = TRUE) %>%
  ungroup()

write.csv(lincs_sum, file.path(DIR_TABLES, "LINCS_reversers_summary.csv"), row.names = FALSE)

p <- ggplot(lincs_sum, aes(x = mean_z_down, y = reorder(drug, mean_z_down))) +
  geom_errorbarh(aes(xmin = min_z_down, xmax = max_z_down), height = 0.15) +
  geom_point(size = 3) +
  facet_wrap(~ MOA_group, scales = "free_y") +
  theme_bw() +
  labs(
    title = "LINCS reversers summarized across contexts",
    x = "Mean z-score (down) with range",
    y = NULL
  )

ggsave(file.path(DIR_FIGURES, "Figure_LINCS_reversers_bottlenecks.png"),
       p, width = 10, height = 7, dpi = 300)

log_msg("Saved LINCS summary table + figure")