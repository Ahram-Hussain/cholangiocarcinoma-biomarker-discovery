# cholangiocarcinoma-biomarker-discovery
Reproducible transcriptomics and biomarker discovery pipeline in Cholangiocarcinoma (TCGA-CHOL) using R, DESeq2, and survival analysis.
# Cholangiocarcinoma Biomarker Discovery — DESeq2 & Survival Pipeline

Differential gene expression and biomarker discovery workflow modeled after the `airway` RNA-seq benchmark pipeline, paired with local `TCGA-CHOL` clinical assets for downstream survival analysis.

## Background
Cholangiocarcinoma (CHOL) is an aggressive biliary tract malignancy with limited early diagnostic markers. Reproducible transcriptomics pipelines help prioritize candidate genes before integrating clinical follow-up data.

## Dataset & Scope
- **Current DE Benchmark:** `airway` Bioconductor dataset (used as a reproducible proxy due to initial GDC download hurdles; dexamethasone-treated vs. untreated airway smooth muscle cells).
- **Clinical Asset (Local):** `clinical.project-tcga-chol.2026-12-26.tar` reserved for downstream Kaplan-Meier and Cox proportional hazards survival modeling.

## Methods
1. Built the `DESeq2` model (`design = ~ cell + dex`) and tested treatment contrast (`trt` vs. `untrt`).
2. Filtered non-missing adjusted p-values (`padj`) and annotated regulation status.
3. Exported differential expression tables and generated a volcano plot using `ggplot2`.

## Results
| Output | File | Notes |
| :--- | :--- | :--- |
| Full DE results table | `deseq2_results.csv` | 18,018 genes; 528 upregulated, 483 downregulated, 17,007 not significant |
| Volcano plot | `volcano_plot.png` | Thresholds: `padj < 0.05` and `\|log2FoldChange\| > 1` |

Top statistical hit in the current run: `ENSG00000152583` (`log2FoldChange` ~ 4.57, `padj` ~ 4.00e-132).

## Reproducibility
Required R packages: `DESeq2`, `ggplot2`, `dplyr`, `tibble`, `airway` (planned survival extension: `survival`, `survminer`).

Steps to reproduce:
1. Clone or open `cholangiocarcinoma-biomarker-discovery`.
2. Run `scripts/01_deseq2_airway.R` to regenerate `deseq2_results.csv` and `volcano_plot.png`.
3. Add `scripts/02_survival.R` once `TCGA-CHOL` clinical fields are extracted and matched.
4. ## Reproducibility
This workflow can be reproduced using **Conda** or directly in **R / RStudio**.

### Option 1: Conda (Recommended)
```bash
conda env create -f environment.yml
conda activate chol-deseq2
bash run_all.sh

## Author
Ahram Hussain — MS Medical Laboratory Sciences (MS-MLS), transcriptomics and bioinformatics portfolio.
GitHub: @Ahram-Hussain
