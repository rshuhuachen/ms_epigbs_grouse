#!/bin/bash

output_file="all_samples_fastqc_quality.txt"

# Write header
echo -e "library\tsample\tbase\tmean\tmedian\tlower_quartile\tupper_quartile\t10th_percentile\t90th_percentile" > "$output_file"

# Loop over libraries
for library in output/lib*; do

    # Get library name
    library_name=$(basename "$library")

    # Loop over FastQC zip files
    for zipfile in "$library"/fastqc_trimmed/*_fastqc.zip; do

        # Skip if no zip files are found
        [ -e "$zipfile" ] || continue

        # Get sample name
        sample=$(basename "$zipfile" _fastqc.zip)

        echo "Processing $library_name / $sample"

        # Extract the Per base sequence quality table
        unzip -p "$zipfile" "*/fastqc_data.txt" | \
        awk '
            /^>>Per base sequence quality/ {
                in_section=1
                next
            }

            /^>>END_MODULE/ {
                in_section=0
            }

            in_section && /^#Base/ {
                next
            }

            in_section && NF >= 7 {
                print
            }
        ' | \
        awk -v library="$library_name" -v sample="$sample" '
            {
                print library "\t" sample "\t" $1 "\t" $2 "\t" $3 "\t" $4 "\t" $5 "\t" $6 "\t" $7
            }
        ' >> "$output_file"

    done
done