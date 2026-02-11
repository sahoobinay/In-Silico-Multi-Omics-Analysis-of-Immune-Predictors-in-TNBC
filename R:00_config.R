# R/00_config.R
suppressPackageStartupMessages({
  library(tidyverse)
})

ROOT <- here::here()

DIR_DATA_RAW       <- file.path(ROOT, "data", "raw")
DIR_DATA_PROCESSED <- file.path(ROOT, "data", "processed")
DIR_OUTPUTS        <- file.path(ROOT, "outputs")
DIR_TABLES         <- file.path(DIR_OUTPUTS, "tables")
DIR_FIGURES        <- file.path(DIR_OUTPUTS, "figures")
DIR_LOGS           <- file.path(DIR_OUTPUTS, "logs")

dir.create(DIR_DATA_PROCESSED, recursive = TRUE, showWarnings = FALSE)
dir.create(DIR_TABLES, recursive = TRUE, showWarnings = FALSE)
dir.create(DIR_FIGURES, recursive = TRUE, showWarnings = FALSE)
dir.create(DIR_LOGS, recursive = TRUE, showWarnings = FALSE)

log_msg <- function(...) {
  msg <- paste0("[", format(Sys.time(), "%Y-%m-%d %H:%M:%S"), "] ", paste(..., collapse = " "))
  cat(msg, "\n")
}