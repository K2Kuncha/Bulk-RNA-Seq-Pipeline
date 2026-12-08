# =========================================================================
# MODULE 3: PCA and volcano plots
# AUTHOR: Kuncha Shashidhar
#
# TEMPLATE: run Modules 1 and 2 first.
# =========================================================================

library(DESeq2)
library(ggplot2)

x <- readRDS("de_results.rds")

vsd <- vst(x$dds, blind = FALSE, nsub = min(1000, sum(rowMeans(counts(x$dds)) > 5)))
pca <- plotPCA(vsd, intgroup = "Condition") + theme_minimal() + labs(title = "PCA of RNA-seq samples")
ggsave("pca.png", pca, width = 6, height = 5, bg = "white")

df <- as.data.frame(x$res)
df <- df[!is.na(df$padj), ]
df$Significant <- ifelse(df$padj < 0.05 & abs(df$log2FoldChange) > 1, "Significant", "Not significant")
volcano <- ggplot(df, aes(log2FoldChange, -log10(padj), color = Significant)) +
  geom_point(alpha = 0.6) +
  scale_color_manual(values = c("Not significant" = "gray", "Significant" = "red")) +
  theme_minimal() +
  labs(title = "Volcano plot", x = "log2 fold change", y = "-log10 adjusted p-value")
ggsave("volcano.png", volcano, width = 6, height = 5, bg = "white")
