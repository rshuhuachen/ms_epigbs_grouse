sample=$(ls output/lib*/output_demultiplex/fastp_clone_stacks/*.fq.gz)
touch qc_results/raw_number_of_reads.txt
for i in $sample
do
	COUNT=$(zcat ${i}  | grep "^@" | wc -l)
	echo $i $COUNT >> qc_results/raw_number_of_reads.txt
done