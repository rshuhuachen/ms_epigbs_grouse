import pandas as pd

def create_barcode_stacks(df, outfile):
with open(outfile, 'w') as outfile:
    for record in df:
        watson_fwd = df.Barcode_R1[1] + 'T'
        watson_rvs = df.Barcode_R2[1] + 'C'
        crick_fwd = df.Barcode_R1[1] + 'C'
        crick_rvs = df.Barcode_R2[1] + 'T'
        outfile.write('%s\t%s\t%s\n%s\t%s\t%s\n' %(watson_fwd,watson_rvs, df.index[1]+'-Watson', crick_fwd, crick_rvs, df.index[1] + '-Crick'))

create_barcode_stacks(snakemake.input[0],snakemake.output[0])

