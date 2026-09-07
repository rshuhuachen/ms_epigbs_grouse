output_file="all_samples_mapping_efficiency.txt"

echo -e "sample\tefficiency" > "$output_file"

for library in output/lib*; do

    for file in "$library"/alignment/*trimmed_filt_merged.1_bismark_bt2_PE_report.txt; do

        sample=$(basename "$file" _trimmed_filt_merged.1_bismark_bt2_PE_report.txt)

        rate=$(grep "Mapping efficiency:" "$file" | sed -E 's/.*:\s*([0-9.]+)%.*/\1/')

        echo -e "${sample}\t${rate}" >> "$output_file"
    
    done

done
