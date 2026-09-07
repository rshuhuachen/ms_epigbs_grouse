sample=$(ls output/lib*/output_demultiplex/fastp_clone_stacks/*.fq.gz)
touch qc_results/raw_number_of_reads.txt
for i in $sample
do
	COUNT=$(zcat ${i}  | grep "^@" | wc -l)
	echo $i $COUNT >> qc_results/raw_number_of_reads.txt
done


bam=$(ls output/lib*/alignment/*.bam)

mkdir -p qc/coverage

for bam in output/lib*/alignment/*.bam; do
    sample=$(basename $bam _bismark_bt2.bam)

    samtools coverage $bam | awk 'NR==2 {print $7}' \
        > qc/coverage/${sample}.coverage.txt
done