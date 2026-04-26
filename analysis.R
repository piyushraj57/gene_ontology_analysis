library(clusterProfiler)
library(org.Hs.eg.db)

genes <- c("TP53","BRCA1","EGFR","MYC","CDK1","AKT1","MTOR","PTEN","RB1","KRAS")

gene_df <- bitr(genes,
                fromType = "SYMBOL",
                toType = "ENTREZID",
                OrgDb = org.Hs.eg.db)

gene_ids <- unique(gene_df$ENTREZID)

ego <- enrichGO(gene = gene_ids,
                OrgDb = org.Hs.eg.db,
                ont = "BP")

png("go_plot.png")
dotplot(ego)
dev.off()