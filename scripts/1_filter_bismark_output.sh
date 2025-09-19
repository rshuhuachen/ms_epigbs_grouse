##### Filter for context: only look at CG #####

for file in output/lib3/methylation_calling/*_bismark_bt2_pe.CX_report.txt.gz
do
zcat "$file" | awk '$6=="CG"' > "${file/CX_report.txt.gz/CpG_report.txt}"
gzip "${file/CX_report.txt.gz/CpG_report.txt}"
mv "${file/CX_report.txt.gz/CpG_report.txt.gz}" /data/processed/AnE/VanOersgroup/2023_Lyrurus_tetrix/epigbs_output/lib3
done

for library in output/lib*
do 
for file in $library/methylation_calling/*_bismark_bt2_pe.CpG_report.txt.gz
do
zcat "$file" | awk '$6="CG"' > "${file/CX_report.txt.gz/CpG_report.txt}"
gzip "${file/CX_report.txt.gz/CpG_report.txt}"
mv "${file/CX_report.txt.gz/CpG_report.txt.gz}" /scratch/VanOersgroup/rebeccac/processed_data/
done
done

#lib 7 unsuccessful, 14 nope, 20 nope


#The columns of the report are:
# <chromosome> <position> <strand> <count methylated> <count unmethylated> <C-context> <trinucleotide context>

##### Filter for 10X #####
for library in output/lib*
do 
for file in $library/methylation_calling/*_bismark_bt2_pe.CpG_report.txt.gz
do
zcat "$file" | awk '$4+$5 > 9' | sed 's/;HRSCAF=/__HRSCAF_/'> "${file/.CpG_report.txt.gz/_filter10X_CpG_report.txt}"
gzip "${file/.CpG_report.txt.gz/_filter10X_CpG_report.txt}"
mv "${file/.CpG_report.txt.gz/_filter10X_CpG_report.txt.gz}" /scratch/VanOersgroup/rebeccac/processed_data/
done
done

#zcat output/lib1/methylation_calling/71_bismark_bt2_pe.CX_report.txt.gz | awk '$4+$5 > 9' > processed_data/71_bismark_bt2_pe_filter10X.CX_report.txt

### in one go

for file in ./*.CpG_report.txt.gz
do
zcat "$file" | awk '$4+$5 > 9' | sed 's/;HRSCAF=/__HRSCAF_/' > "${file/.CpG_report.txt.gz/_filter10X_CpG_report.txt}"
gzip "${file/.CpG_report.txt.gz/_filter10X_CpG_report.txt}"
done

for file in ./*_CpG_report.txt.gz
do
zcat "$file" | sed 's/;HRSCAF=/__HRSCAF_/' > "${file/_CpG_report.txt.gz/_CpG_report.txt}"
gzip "${file/_CpG_report.txt.gz/_CpG_report.txt}"
done

#replace tab with space
for file in ./*_CpG_report.txt.gz
do
zcat "$file" | sed 's/\t/ /g' > "${file/_CpG_report.txt.gz/_CpG_report.txt}"
gzip "${file/_CpG_report.txt.gz/_CpG_report.txt}"
done

#### REDO #####

cd /scratch/VanOersgroup/rebeccac/processed_data2
for i in {1..20}; do mkdir lib$i ; done
mkdir lib99

### all in one: but first merge r1 and r2 and then filter by 10X
# steps: only take cpg
# only take minus/plus strand
# only with any coverage
# edit scaffold names to load into methylkit, replace ; with __
# make a chr_pos column, in minus file (unmethylated) is scaf_pos, in plus file it's pos -1 to obtain same position from complementary cpg in minus file
# merge plus and minus strand and sort by chr_pos
# sum C and T per CHR_POS
# then filter by 10X
#lib 1-10 on niooo0002, lib 11-99 nioo0003
cd /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output
LIB="lib_merge"
for file in $LIB/methylation_calling/*_bismark_bt2_pe.C*.txt.gz #both for those libs with CpG and CX reports
do
zcat "$file" | awk '$6=="CG"' | awk '$3 == "+"' | awk '$4+$5 > 0' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2,$4,$5,$6,$7}' > "${file/_report.txt.gz/_CpG_report_plus.txt}"
zcat "$file" | awk '$6=="CG"' | awk '$3 == "-"' | awk '$4+$5 > 0' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2-1,$4,$5,$6,$7}' > "${file/_report.txt.gz/_CpG_report_minus.txt}" 
cat "${file/_report.txt.gz/_CpG_report_plus.txt}"  "${file/_report.txt.gz/_CpG_report_minus.txt}" | sort -k4 | awk '{a[$4]+=$5; b[$4]+=$6}END{for (i in a){print i,a[i],b[i]}}' | sed 's/\t/ /g' | sed 's/___/ /g' | awk '$3 + $4 > 9' | awk '{print $1,$2,"+",$3,$4,$5,"CG"}'> "${file/_report.txt.gz/_CpG_report_merge_10X.txt}"
rm "${file/_report.txt.gz/_CpG_report_plus.txt}"
rm "${file/_report.txt.gz/_CpG_report_minus.txt}"
gzip "${file/_report.txt.gz/_CpG_report_merge_10X.txt}"
mv "${file/_report.txt.gz/_CpG_report_merge_10X.txt.gz}" /data/processed/AnE/VanOersgroup/2023_Lyrurus_tetrix/epigbs_output/$LIB
done


#try with one first
for file in *_bismark_bt2_pe.C*.txt.gz #both for those libs with CpG and CX reports
do
zcat "$file" | awk '$6="CG"' | awk '$3 == "+"' | awk '$4+$5 > 0' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2-1,$4,$5,$6,$7}' > "${file/_report.txt.gz/_CpG_report_plus.txt}"
zcat "$file" | awk '$6="CG"' | awk '$3 == "-"' | awk '$4+$5 > 0' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2,$4,$5,$6,$7}' > "${file/_report.txt.gz/_CpG_report_minus.txt}" 

cat "${file/_report.txt.gz/_CpG_report_plus.txt}"  "${file/_report.txt.gz/_CpG_report_minus.txt}" | sort -k4 | awk '{a[$4]+=$5; b[$4]+=$6}END{for (i in a){print i,a[i],b[i]}}' | sed 's/\t/ /g' | sed 's/___/ /g' | awk '$3 + $4 > 9' > "${file/_report.txt.gz/_CpG_report_merge_10X.txt}"

rm "${file/_report.txt.gz/_CpG_report_plus.txt}"
rm "${file/_report.txt.gz/_CpG_report_minus.txt}"

gzip "${file/_report.txt.gz/_CpG_report_merge_10X.txt}"
done

#subset for check
#first, get files that methylkit would use (don't change the -1 in the pos yet)
zcat 114_bismark_bt2_pe.CX_report.txt.gz | awk '$6="CG"' | awk '$3 == "+"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | head > test_plus.txt 
zcat 114_bismark_bt2_pe.CX_report.txt.gz| awk '$6="CG"' | awk '$3 == "-"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | head  > test_minus.txt
cat test_plus.txt test_minus.txt  > test_plusminus.txt

#second one (tail) just so we can unite in methylkit, but ignore results for now
zcat 114_bismark_bt2_pe.CX_report.txt.gz | awk '$6="CG"' | awk '$3 == "+"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | tail > test_plus_2.txt 
zcat 114_bismark_bt2_pe.CX_report.txt.gz| awk '$6="CG"' | awk '$3 == "-"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | tail  > test_minus_2.txt
cat test_plus_2.txt test_minus_2.txt  > test_plusminus_2.txt

#then, same files but adjust the position
zcat 114_bismark_bt2_pe.CX_report.txt.gz | awk '$6="CG"' | awk '$3 == "+"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2-1,$4,$5,$6,$7}'| head > test_manual_plus.txt 
zcat 114_bismark_bt2_pe.CX_report.txt.gz| awk '$6="CG"' | awk '$3 == "-"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2,$4,$5,$6,$7}' | head  > test_manual_minus.txt
cat test_manual_plus.txt test_manual_minus.txt  | sort -k2 > test_manualmerge.txt

#zcat 114_bismark_bt2_pe.CX_report.txt.gz | awk '$6="CG"' | awk '$3 == "+"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2-1,$4,$5,$6,$7}'| tail > test_manual_plus_2.txt 
#zcat 114_bismark_bt2_pe.CX_report.txt.gz| awk '$6="CG"' | awk '$3 == "-"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2,$4,$5,$6,$7}' | tail  > test_manual_minus_2.txt
#cat test_manual_plus_2.txt test_manual_minus_2.txt  > test_manual_plusminus_2.txt

#merge 
cat test_manualmerge.txt | sort -k4 | awk '{a[$4]+=$5; b[$4]+=$6}END{for (i in a){print i,a[i],b[i]}}' | sed 's/\t/ /g' | sed 's/___/ /g' | sort -k2 | awk '{print $1,$2,$3,$4,$5,"CG"}'> test_manualmerge_correct.txt

#move to R to compare
R
library(methylKit);library(tidyverse);library(data.table)

file <- list.files( path = "/home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/try", pattern = "test_plusminus", full.names=T)
file <- as.list(file)
ids <- as.list(file)

test_merge <- methRead(file, pipeline = "bismarkCytosineReport",
                      sample.id = ids, assembly = "ltet", 
                      treatment = c(rep(1,2)), context = "CpG", header = FALSE, mincov = 0,
                      sep = " ")

test <- methylKit::unite(test_merge, destrand = TRUE, min.per.group = 0L, mc.cores = 8)                      
test_data <- methylKit::getData(test)
test_data %>% select(c("chr", "start", "numCs2", "numTs2"))

## do another subset check based on changing the -1 to the minus strand

#then, same files but adjust the position
zcat 114_bismark_bt2_pe.CX_report.txt.gz | awk '$6="CG"' | awk '$3 == "+"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2,$4,$5,$6,$7}'| head > test_manual_plus_v2.txt 
zcat 114_bismark_bt2_pe.CX_report.txt.gz| awk '$6="CG"' | awk '$3 == "-"' | awk '$4+$5 > 5' | sed 's/;HRSCAF=/__HRSCAF_/' | awk '{print $1,$2,$3,$1"___"$2-1,$4,$5,$6,$7}' | head  > test_manual_minus_v2.txt
cat test_manual_plus_v2.txt test_manual_minus_v2.txt  | sort -k2 > test_manualmerge_v2.txt

#merge 
cat test_manualmerge_v2.txt | sort -k4 | awk '{a[$4]+=$5; b[$4]+=$6}END{for (i in a){print i,a[i],b[i]}}' | sed 's/\t/ /g' | sed 's/___/ /g' | sort -k2 > test_manualmerge_correct_v2.txt
#correct, exactly the same as methylkit
