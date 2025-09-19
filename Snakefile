include: "src/rules/common.smk"


if config["mode"] == "reference":
    include: "src/rules/fastqc-ref.rules"
    include: "src/rules/reference.rules"
    include: "src/rules/demultiplex.rules"
    include: "src/rules/trimming.rules"


if config["mode"] == "denovo":
    include: "src/rules/demultiplex.rules"
    include: "src/rules/denovo.rules"
    include: "src/rules/trimming.rules"
    include: "src/rules/fastqc.rules"

if config["mode"]== "reference":
    rule all:
        input: expand("{out}/output_demultiplex/fastp_clone_stacks/{sample}-Watson.1.fq.gz \
            {out}/output_demultiplex/fastp_clone_stacks/{sample}-Watson.2.fq.gz \
            {out}/output_demultiplex/fastp_clone_stacks/{sample}-Crick.1.fq.gz \
            {out}/output_demultiplex/fastp_clone_stacks/{sample}-Crick.2.fq.gz \
            {out}/fastqc_trimmed/{sample}_trimmed_filt_merged.{read}_fastqc.html \
            {out}/multiQC_report.html \
            {out}/cutadapt/{sample}_trimmed_filt_merged.1.fq.gz \
            {out}/cutadapt/{sample}_trimmed_filt_merged.2.fq.gz \
            {out}/alignment/{sample}_trimmed_filt_merged.1_bismark_bt2_pe.bam \
            {out}/methylation_calling/{sample}_bismark_bt2_pe.CpG_report.txt.gz \
            {out}/snp_calling/snp.vcf.gz".split(),out=config["output_dir"],sample=SAMPLES, read=[1,2])

if config["mode"]== "denovo":
    rule all:
        input: expand("{out}/output_demultiplex/Watson_R2.fq.gz \
            {out}/output_demultiplex/Watson_R1.fq.gz \
            {out}/output_demultiplex/Crick_R2.fq.gz \
            {out}/output_demultiplex/Crick_R1.fq.gz \
            {out}/fastqc/ \
            {out}/multiQC_report.html \
            {out}/output_denovo/consensus_cluster.renamed.fa \
            {out}/cutadapt/{sample}_trimmed_filt_merged.1.fq.gz \
            {out}/cutadapt/{sample}_trimmed_filt_merged.1.fq.gz \
            {out}/alignment/{sample}_trimmed_filt_merged.1_bismark_bt2_pe.bam \
            {out}/methylation_calling/{sample}_bismark_bt2_pe.CpG_report.txt.gz \
            {out}/snp_calling/snp.vcf.gz".split(),out=config["output_dir"],sample=SAMPLES)



if config["mode"]== "mergedbam":
    rule all:
        input: expand("{out}/output_demultiplex/fastp_clone_stacks/{sample}-Watson.1.fq.gz \
            {out}/output_demultiplex/fastp_clone_stacks/{sample}-Watson.2.fq.gz \
            {out}/output_demultiplex/fastp_clone_stacks/{sample}-Crick.1.fq.gz \
            {out}/output_demultiplex/fastp_clone_stacks/{sample}-Crick.2.fq.gz \
            {out}/fastqc_trimmed/{sample}_trimmed_filt_merged.{read}_fastqc.html \
            {out}/multiQC_report.html \
            {out}/cutadapt/{sample}_trimmed_filt_merged.1.fq.gz \
            {out}/cutadapt/{sample}_trimmed_filt_merged.2.fq.gz \
            {out}/alignment/{sample}_trimmed_filt_merged.1_bismark_bt2_pe.bam \
            {out}/methylation_calling/{sample}_bismark_bt2_pe.CpG_report.txt.gz \
            {out}/snp_calling/snp.vcf.gz".split(),out=config["output_dir"],sample=SAMPLES, read=[1,2])