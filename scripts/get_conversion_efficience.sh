for library in output/lib*
do 
  for file in $library/methylation_calling/*_trimmed_filt_merged.1_bismark_bt2_pe_splitting_report.txt
  do
    value=$(grep "C methylated in CHH context" "$file" | sed -E 's/.*:\s*([0-9.]+)%.*/\1/')
    echo "$library $(basename "$file") $value" >> CHH_values.txt
  done
done