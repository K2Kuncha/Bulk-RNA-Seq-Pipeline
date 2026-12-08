# =========================================================================
# MODULE 2: DESeq2 differential expression
# AUTHOR: Kuncha Shashidhar
#
# TEMPLATE: run Module 1 first.
# =========================================================================

library(DESeq2)

dds <- DESeq(readRDS("dds_initialized.rds"))

# Compare 'Disease' with 'Control'; edit these names to match your metadata
res <- results(dds, contrast = c("Condition", "Disease", "Control"))
# Shrink fold changes of noisy, low-count genes
res_shrunk <- lfcShrink(dds, contrast = c("Condition", "Disease", "Control"), res = res, type = "normal")

sig_genes <- subset(res_shrunk, padj < 0.05)
sig_genes <- sig_genes[order(sig_genes$log2FoldChange, decreasing = TRUE), ]
write.csv(as.data.frame(sig_genes), "significant_genes.csv")
saveRDS(list(dds = dds, res = res_shrunk), "de_results.rds")
cat("Genes with adjusted p < 0.05:", nrow(sig_genes), "\n")
