#### Packages ####

pacman::p_load(tidyverse, data.table, methylKit)

files <- NULL
for (i in c(1:20, 99)){
  files_i <- list.files(path=paste0("/data/processed/AnE/VanOersgroup/2023_Lyrurus_tetrix/epigbs_output/lib", i), pattern = "merge", 
                        full.names=T)
  files <- c(files, files_i)
  rm(files_i) 
}

## get id's
files <- as.data.frame(files)
files$ids <- gsub("/data/processed/AnE/VanOersgroup/2023_Lyrurus_tetrix/epigbs_output/|_bismark_bt2_pe.CX_CpG_report_merge_10X.txt.gz|_bismark_bt2_pe.CpG_CpG_report_merge_10X.txt.gz", "", files$files)
files$ids <- gsub("/", "_", files$ids)
files$epi_nr <- gsub(".*_", "", files$ids)

## we sequenced a few samples in multiple libraries,
# as these samples contain different cell populations, we
# only use one of the two files and chose the files that have
# the most reads 
# the ones with less reads are deleted here

files <- subset(files, ids != "lib99_1")
files <- subset(files, ids != "lib2_7")
files <- subset(files, ids != "lib8_32")
files <- subset(files, ids != "lib14_56")
files <- subset(files, ids != "lib99_63")
files <- subset(files, ids != "lib20_70")
files <- subset(files, ids != "lib1_71")
files <- subset(files, ids != "lib1_111")
files <- subset(files, ids != "lib20_119")
files <- subset(files, ids != "lib9_121")
files <- subset(files, ids != "lib20_135")
files <- subset(files, ids != "lib11_136")
files <- subset(files, ids != "lib12_175")
files <- subset(files, ids != "lib13_176")
files <- subset(files, ids != "lib20_191")
files <- subset(files, ids != "lib7_250")

write.csv(files, "output/list_ids_in_order.csv", row.names = F, quote=F)

#as list for methylkit
ids <- as.list(files$ids)
files <- as.list(files$files)

# import the data with methylkit
ltet_meth <- methRead(files, pipeline = "bismarkCytosineReport",
                      sample.id = ids, assembly = "ltet", 
                      treatment = c(rep(1, each =length(ids))), context = "CpG",
                      sep = " ")

save(ltet_meth, file = "output/ltet_methylkit_raw.RData")

#filter for percentile coverage
ltet_meth_cov <- filterByCoverage(ltet_meth, lo.count=10, hi.perc=99.9)

# unite
united_ltet <- unite(ltet_meth_cov, destrand = FALSE, min.per.group=1L)

save(united_ltet, file = "output/ltet_methylkit_united.RData")

## check
PCASamples(united_ltet, screeplot=TRUE)
