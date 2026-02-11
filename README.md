# In-Silico-Multi-Omics-Analysis-of-Immune-Predictors-in-TNBC

AI_TNBC/
├── README.md
├── LICENSE
├── .gitignore
├── renv.lock                      # optional but recommended
├── renv/                          # optional but recommended
├── data/
│   ├── raw/
│   │   ├── tcga/                  # raw Xena downloads (optional)
│   │   └── metabric/              # raw cBioPortal files
│   └── processed/
│       ├── tcga_expr_tnbc.rds
│       ├── tcga_meta_tnbc.rds
│       ├── metabric_expr_tnbc.rds
│       ├── metabric_meta_tnbc.rds
│       ├── tcga_pathway_scores.rds
│       ├── tcga_degs_immune.rds
│       ├── lincs_reversers.tsv
│       └── cmap/
│           ├── CMap_UP_ImmuneHigh_vs_Low.txt
│           └── CMap_DOWN_ImmuneHigh_vs_Low.txt
├── R/
│   ├── 00_config.R
│   ├── 01_load_data_tcga.R
│   ├── 02_load_data_metabric.R
│   ├── 03_immune_scores_xcell_mhc2_cis.R
│   ├── 04_pathway_scores_gsva_hallmark.R
│   ├── 05_modeling_cv_tcga.R
│   ├── 06_deg_limma_immune_stratified.R
│   ├── 07_prepare_cmap_lists.R
│   ├── 08_lincs_in_silico_inhibition.R
│   ├── 09_meta_analysis_tcga_metabric.R
│   ├── 10_make_figures.R
│   └── 99_run_all.R
├── outputs/
│   ├── tables/
│   ├── figures/
│   └── logs/
└── docs/
    ├── methods.md
    └── figure_legends.md
