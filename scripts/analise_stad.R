# Rubem Ferreira da Silva | MSc em Oncologia e Ciências Médicas
# Execute na raiz do projeto.
# install.packages(c("BiocManager", "data.table"))
# BiocManager::install("maftools")

# 16. Prática em R com o TCGA-STAD
library(maftools)
library(data.table)
packageVersion("maftools")

maf_file <- "data/TCGA-STAD.maf.gz"
stopifnot(file.exists(maf_file))
stad <- read.maf(maf = maf_file)
stad


# 17. O que o read.maf() informa?
nrow(stad@maf.silent)
table(stad@maf.silent$Variant_Classification)


# 18. Quantas variantes e quantas amostras?
gene_summary <- getGeneSummary(stad)
sample_summary <- getSampleSummary(stad)

gene_summary[Hugo_Symbol == "TP53",
  .(total, MutatedSamples)]

summary(sample_summary$total)
slotNames(stad)
dim(stad@data)
colnames(stad@data)
head(stad@data)
uniqueN(stad@data$Tumor_Sample_Barcode)
table(stad@data$Variant_Classification)
table(stad@data$Variant_Type)
table(stad@data$Chromosome)
head(gene_summary[order(-MutatedSamples)], 20)
head(sample_summary, 20)

# 19. Panorama mutacional das 431 amostras
plotmafSummary(
  maf = stad, rmOutlier = FALSE,
  addStat = "median",
  dashboard = TRUE
)


# 20. Os 20 genes mais frequentes
oncoplot(maf = stad, top = 20)


# 21. Dez genes de interesse no câncer gástrico
genes_gac <- c(
  "TP53", "ARID1A", "PIK3CA",
  "CDH1", "KRAS", "CTNNB1",
  "RHOA", "ERBB2", "APC", "SMAD4"
)
oncoplot(maf = stad, genes = genes_gac,
         fontSize = 0.9)
gene_summary[Hugo_Symbol %in% genes_gac]

# 22. Transições e transversões
stad_titv <- titv(
  maf = stad, plot = FALSE,
  useSyn = TRUE
)
plotTiTv(res = stad_titv)


stopifnot("HGVSp_Short" %in% names(stad@data))

# 23. Onde se concentram as variantes de TP53?
lollipopPlot(
  maf = stad, gene = "TP53",
  AACol = "HGVSp_Short",
  showMutationRate = TRUE,
  labelPos = c(175, 245, 248, 249, 273, 282)
)


# 24. Onde se concentram as variantes de PIK3CA?
lollipopPlot(
  maf = stad, gene = "PIK3CA",
  AACol = "HGVSp_Short",
  showMutationRate = TRUE,
  labelPos = c(542, 545, 1047)
)


cols <- c("t_depth","t_ref_count","t_alt_count")
stopifnot(all(cols %in% names(stad@data)))
stad@data[, (cols) := lapply(.SD, function(x) as.numeric(as.character(x))), .SDcols=cols]

# 25. Como calcular a VAF no tumor?
stad@data[, allele_depth :=
  t_ref_count + t_alt_count]

stad@data[, t_vaf := fifelse(
  is.finite(allele_depth) &
  t_ref_count >= 0 & t_alt_count >= 0 &
  allele_depth > 0,
  t_alt_count / allele_depth, NA_real_
)]
summary(stad@data$t_depth - stad@data$allele_depth)
summary(stad@data$t_vaf)
sum(is.na(stad@data$t_vaf))
stopifnot(all(is.na(stad@data$t_vaf) | between(stad@data$t_vaf,0,1)))

# 26. VAF nos sete genes selecionados
genes_vaf <- c(
  "TP53", "ARID1A", "PIK3CA",
  "CDH1", "KRAS", "CTNNB1", "RHOA"
)
plotVaf(maf = stad, vafCol = "t_vaf",
        genes = genes_vaf)
vaf_summary <- stad@data[Hugo_Symbol %in% genes_vaf & is.finite(t_vaf),
  .(n_variants=.N, mean_VAF=mean(t_vaf), median_VAF=median(t_vaf), IQR_VAF=IQR(t_vaf)),
  by=Hugo_Symbol][order(-median_VAF)]
print(vaf_summary)

# 27. Coocorrência e exclusividade mútua
interactions <- somaticInteractions(
  maf = stad, top = 25,
  pvalue = c(0.05, 0.01),
  plotPadj = TRUE,
  returnAll = TRUE
)


# 28. Quais pares passam pelo filtro estatístico?
interactions <- as.data.table(interactions)
interactions_sig <- interactions[
  !is.na(pAdj) & pAdj < 0.05
][order(pAdj)]

cooccurrence <- interactions_sig[
  oddsRatio > 1]
mutual_exclusivity <- interactions_sig[
  oddsRatio < 1]
print(head(interactions_sig))

dir.create("results",showWarnings=FALSE)
out <- list(gene_summary, sample_summary, vaf_summary, interactions, interactions_sig, cooccurrence, mutual_exclusivity)
files <- c("01_gene_summary","02_sample_summary","03_vaf_summary","04_somatic_interactions","05_significant_interactions","06_cooccurrence","07_mutual_exclusivity")
for(i in seq_along(out)) fwrite(out[[i]],file.path("results",paste0(files[i],".csv")))

# 29. Como reproduzir e discutir os resultados?
saveRDS(stad, "results/TCGA_STAD_MAF.rds")
capture.output(sessionInfo(),
  file = "results/sessionInfo.txt")

