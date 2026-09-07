#!/bin/bash

output_file="all_samples_coverage_CG.txt"

echo -e "sample\tmean_coverage\tmedian_coverage" > "$output_file"

for library in output/lib*; do

    for file in "$library"/methylation_calling/*_report.txt.gz; do

        # Skip if no files were found
        [ -e "$file" ] || continue

        # Extract sample name
        sample=$(basename "$file" _report.txt.gz)

        # Extract coverage for CG sites
        zcat "$file" | \
            awk '$6 == "CG" {print $4 + $5}' > tmp_cov.txt

        # Calculate mean
        mean=$(awk '
            {
                sum += $1
                n++
            }
            END {
                if (n > 0)
                    print sum/n
                else
                    print "NA"
            }
        ' tmp_cov.txt)

        # Calculate median
        median=$(sort -n tmp_cov.txt | awk '
            {
                a[NR] = $1
            }
            END {
                if (NR == 0)
                    print "NA"
                else if (NR % 2 == 1)
                    print a[(NR+1)/2]
                else
                    print (a[NR/2] + a[NR/2+1])/2
            }
        ')

        # Add result to combined file
        echo -e "${sample}\t${mean}\t${median}" >> "$output_file"

        rm tmp_cov.txt

    done

done


output_file="all_samples_coverage_CG_min10X.txt"

echo -e "sample\tmean_coverage\tmedian_coverage" > "$output_file"

for library in /data/processed/AnE/VanOersgroup/2023_Lyrurus_tetrix/epigbs_output/lib*; do

    for file in "$library"/*_bismark_bt2_pe.CX_CpG_report_merge_10X.txt.gz; do

        # Skip if no files were found
        [ -e "$file" ] || continue

        # Extract sample name
        sample=$(basename "$file" _bismark_bt2_pe.CpG_report.txt.gz)

        # Extract coverage for CG sites
        zcat "$file" | \
            awk '$6 == "CG" {print $4 + $5}' > tmp_cov.txt

        # Calculate mean
        mean=$(awk '
            {
                sum += $1
                n++
            }
            END {
                if (n > 0)
                    print sum/n
                else
                    print "NA"
            }
        ' tmp_cov.txt)

        # Calculate median
        median=$(sort -n tmp_cov.txt | awk '
            {
                a[NR] = $1
            }
            END {
                if (NR == 0)
                    print "NA"
                else if (NR % 2 == 1)
                    print a[(NR+1)/2]
                else
                    print (a[NR/2] + a[NR/2+1])/2
            }
        ')

        # Add result to combined file
        echo -e "${sample}\t${mean}\t${median}" >> "$output_file"

        rm tmp_cov.txt

    done

done