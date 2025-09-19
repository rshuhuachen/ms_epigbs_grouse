##### Here we'll explore some of the basic stats from the epigbs output #####

### Load packages ###

pacman::p_load(tidyverse, data.table, readxl)
theme_set(theme_classic())

### where do we lose reads? ####

# before/after deduplication
files <- list.files(path=paste0("~/PhD_grouse/epigbs2-grouse/output/lib1/log"), pattern = "clones.log",
                    full.names=T)

for (i in c(2:20, 99)){
  files_lib <- list.files(path=paste0("~/PhD_grouse/epigbs2-grouse/output/lib", i, "/log"), pattern = "clones.log",
                          full.names=T)
  
  files <<- c(files, files_lib)}

process_radtags <- fread(files[1])
process_radtags$lib <- "lib1"

for (i in 2:length(files)){
  process_radtags_1 <- fread(files[i])
  process_radtags_1$lib <- paste0("lib", i)
  process_radtags <<- rbind(process_radtags, process_radtags_1)}

rm(process_radtags_1)
rm(files_lib)

process_radtags <- process_radtags %>% relocate(lib, .before="input read pairs")                                              

#### Raw reads ####

raw_reads <- fread("qc_results/raw_number_of_reads.txt")
names(raw_reads)<-c("sample", "raw_reads")
raw_reads$sample <- gsub("output/", "", raw_reads$sample)
raw_reads$sample <- gsub("output_demultiplex/fastp_clone_stacks/", "", raw_reads$sample)
raw_reads$sample <- gsub(".fq.gz", "", raw_reads$sample)
raw_reads <- raw_reads %>% separate(sample, into = c("lib", "sample"), sep = "/", convert = TRUE)
raw_reads <- raw_reads %>% separate(sample, into = c("sample", "read"), sep = "-", convert = TRUE)
raw_reads$sample_id <- paste0(raw_reads$lib, "_", raw_reads$sample)
# count reads, sum all 4

raw_reads_persample <- aggregate(raw_reads$raw_reads, by = list(raw_reads$sample_id), FUN = sum)
names(raw_reads_persample) <- c("sample_id", "raw_reads")
#### Aligned reads ####

files <- list.files(path=paste0("~/PhD_grouse/epigbs2-grouse/output/lib1/multiQC_report_data"), pattern = "bismark_alignment",
                      full.names=T)

for (i in c(2:20, 99)){
  files_lib <- list.files(path=paste0("~/PhD_grouse/epigbs2-grouse/output/lib", i, "/multiQC_report_data"), pattern = "bismark_alignment",
                      full.names=T)
  
  files <<- c(files, files_lib)}

# read files
align <- fread(files[1])
align$lib <- "lib1"

for (i in 2:length(files)){
  align_1 <- fread(files[i])
  align_1$lib <- paste0("lib", i)
  align <<- rbind(align, align_1)}

rm(align_1)
rm(files_lib)

## clean
align <- align %>% relocate(lib, .after=Sample)

## plot distribution of alignments
#aligned reads
ggplot(align) + geom_histogram(aes(x = aligned_reads/1000))

summary(align$aligned_reads)

#percent aligned
ggplot(align) + geom_histogram(aes(x = percent_aligned ))

summary(align$percent_aligned)

#total C's
ggplot(align) + geom_histogram(aes(x = total_c/1000))
summary(align$total_c)

#methylated C's
ggplot(align) + geom_histogram(aes(x = percent_cpg_meth))
summary(align$percent_cpg_meth)

## look at duplicated samples
dups <- align %>% filter(duplicated(Sample))

dups_both <- subset(align, Sample %in% dups$Sample)

#### multiqc fastqc / general ####

files <- list.files(path=paste0("~/PhD_grouse/epigbs2-grouse/output/lib1/multiQC_report_data"), pattern = "multiqc_fastqc",
                    full.names=T)

for (i in c(2:20, 99)){
  files_lib <- list.files(path=paste0("~/PhD_grouse/epigbs2-grouse/output/lib", i, "/multiQC_report_data"), pattern = "multiqc_fastqc",
                          full.names=T)
  
  files <<- c(files, files_lib)}

# read files
fastqc <- fread(files[1])
fastqc$lib <- "lib1"

for (i in 2:length(files)){
  fastqc_1 <- fread(files[i])
  fastqc_1$lib <- paste0("lib", i)
  fastqc <<- rbind(fastqc, fastqc_1)}

rm(fastqc_1)
rm(files_lib)

### combine all info in per library and per sample:

lib_qc <- process_radtags
sample_qc <- left_join(align, fastqc, by = c("Sample", "lib"))

sample_qc$Sample <- gsub("_.*", "", sample_qc$Sample)
sample_qc$sample_id <- paste0(sample_qc$lib, "_", sample_qc$Sample)

sample_qc$lib <- gsub("lib21", "lib99", sample_qc$lib)
sample_qc$sample_id <- gsub("lib21", "lib99", sample_qc$sample_id)

sample_qc <- left_join(sample_qc, raw_reads_persample, by = "sample_id")

write.table(lib_qc, file = "qc_results/lib_qc.txt")
write.table(sample_qc, file = "qc_results/sample_qc.txt")

# load in data from library prep, concentrations etc.

lib_qc <- read.table("qc_results/lib_qc.txt")
sample_qc <- read.table("qc_results/sample_qc.txt")

#system("ln ~/PhD_grouse/methylation_grouse/labwork/UPDATING_updated_locfile_library_NIOO.xlsx ~/PhD_grouse/epigbs2-grouse/scripts/labwork")
system("ln ~/PhD_grouse/methylation_grouse/labwork/nanodrop/concentrations_clean.RData ~/PhD_grouse/epigbs2-grouse/scripts/labwork")

load(file = "~/PhD_grouse/epigbs2-grouse/scripts/labwork/concentrations_clean.RData")

#merge

sample_qc_conc <- left_join(sample_qc, conc_clean, by = "sample_id")

write.table(sample_qc_conc, file = "qc_results/sample_qc_conc.txt", row.names=F)
