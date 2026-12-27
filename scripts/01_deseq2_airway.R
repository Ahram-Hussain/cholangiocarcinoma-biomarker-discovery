setwd("C:/Users/Aslam Computer/Documents/cholangiocarcinoma-biomarker-discovery")

suppressPackageStartupMessages({
  library(DESeq2)
  library(ggplot2)
  library(dplyr)
  library(tibble)
  library(airway)
})

dir.create("results", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

data("airway")
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds <- DESeq(dds)
res <- results(dds, contrast = c("dex", "trt", "untrt"))

res_df <- as.data.frame(res) %>%
  rownames_to_column("gene") %>%
  filter(!is.na(padj)) %>%
  mutate(
    neg_log10_padj = -log10(padj),
    sig = case_when(
      padj < 0.05 & log2FoldChange > 1  ~ "Upregulated",
      padj < 0.05 & log2FoldChange < -1 ~ "Downregulated",
      TRUE ~ "Not Significant"
    )
  )

write.csv(res_df, "results/deseq2_results.csv", row.names = FALSE)

p <- ggplot(res_df, aes(x = log2FoldChange, y = neg_log10_padj, color = sig)) +
  geom_point(alpha = 0.6, size = 1.4) +
  scale_color_manual(values = c(
    "Upregulated" = "#d62728",
    "Downregulated" = "#1f77b4",
    "Not Significant" = "#999999"
  )) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", linewidth = 0.4) +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", linewidth = 0.4) +
  theme_minimal() +
  labs(
    title = "DESeq2 Volcano Plot (airway)",
    x = "log2 Fold Change",
    y = "-log10(padj)",
    color = "Status"
  )

ggsave("figures/volcano_plot.png", p, width = 7, height = 5, dpi = 300)
