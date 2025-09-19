#### duplicated samples: ####
# manually merge -n and put resulting bam file in a new 'lib' folder

#111 lib 1 and 99 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/111_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib1/alignment/111_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib99/alignment/111_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#71 lib 1 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/71_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib1/alignment/71_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/71_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#1 lib 2 and 99 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/1_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib2/alignment/1_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib99/alignment/1_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#7 lib 2 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/7_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib2/alignment/7_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/7_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#191 lib 3 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/191_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib3/alignment/191_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/191_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#250 lib 7 and 99 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/250_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib7/alignment/250_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib99/alignment/250_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#119 lib 8 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/119_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib8/alignment/119_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/119_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#32 lib 8 and 99 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/32_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib8/alignment/32_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib99/alignment/32_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#121 lib 9 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/121_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib9/alignment/121_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/121_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#63 lib 9 and 99 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/63_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib9/alignment/63_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib99/alignment/63_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#135 lib 10 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/135_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib10/alignment/135_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/135_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#136 lib 11 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/136_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib11/alignment/136_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/136_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#175 lib 12 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/175_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib12/alignment/175_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/175_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#176 lib 13 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/176_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib13/alignment/176_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/176_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#56 lib 14 and 99 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/56_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib14/alignment/56_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib99/alignment/56_trimmed_filt_merged.1_bismark_bt2_pe.bam 

#70 lib 17 and 20 - done
singularity run --cleanenv --fakeroot --bind /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse,/home/nioo/rebeccash/tmp:/tmp --env PYTHONNOUSERSITE=1 \
    --overlay /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse \
    /home/nioo/rebeccash/singularity/samtools_1.14--hb421002_0.sif \
    samtools merge -n output/lib_merge/alignment/70_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib17/alignment/70_trimmed_filt_merged.1_bismark_bt2_pe.bam /home/nioo/rebeccash/PhD_grouse/epigbs2-grouse/output/lib20/alignment/70_trimmed_filt_merged.1_bismark_bt2_pe.bam 

