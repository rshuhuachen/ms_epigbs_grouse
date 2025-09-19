#### Packages ####

pacman::p_load(tidyverse, data.table, methylKit)

#### Read in filtered data ####
files <- NULL
for (i in c(1:20, 99)){
  files_i <- list.files(path=paste0("/scratch/VanOersgroup/rebeccac/processed_data/lib", i), pattern = "filter10X",
                    full.names=T)
  files <- c(files, files_i)
  rm(files_i)
  }


## get id's
ids <- gsub("/scratch/VanOersgroup/rebeccac/processed_data/", "", files)
ids <- gsub("_bismark_bt2_pe_filter10X_CpG_report.txt.gz", "", ids)
ids <- gsub("_bismark_bt2_pe._filter10X_CpG_report.txt.gz", "", ids)
ids <- gsub("/", "_", ids)

ids <- as.list(ids)
files <- as.list(files)

ltet_meth <- methRead(files, pipeline = "bismarkCytosineReport",
                      sample.id = ids, assembly = "ltet", 
                      treatment = c(rep(1, each =length(ids))), context = "CpG",
                      sep = " ")

ltet_meth_unite <- methylKit::unite(ltet_meth, destrand = TRUE, min.per.group = 1L, mc.cores = 8)



