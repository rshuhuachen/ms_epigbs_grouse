import pandas as pd
from  argparse import ArgumentParser


def create_barcode_file(df, outfilepath):

    with open(outfilepath, 'w') as outfile:
        for sample in df.index:
            watson_fwd = df['Barcode_R1'].loc[sample] + 'T'
            watson_rvs = df['Barcode_R2'].loc[sample] + 'C'
            crick_fwd = df['Barcode_R1'].loc[sample] + 'C'
            crick_rvs = df['Barcode_R2'].loc[sample] + 'T'
            outfile.write('%s\t%s\t%s\n%s\t%s\t%s\n' %(watson_fwd,watson_rvs, sample +'-Watson', crick_fwd, crick_rvs, sample + '-Crick'))


def _prepare_argparser():
    """ Prepare artparser object. New arguments will be added in this function first
    """
    description = """"""
    
    argparser = ArgumentParser(description=description)
    argparser.add_argument("-i", "--input-file",dest="ifile", type=str, required=True, 
                            help="Input sample sheet")
    argparser.add_argument("-o", "--output-file",dest="ofile", type=str, required=True, 
                            help="Output barcode file for Stacks")                        
    return argparser

def main():
    argparser = _prepare_argparser()
    args = argparser.parse_args()
    
    ifilename = args.ifile
    ofilename = args.ofile
    
    df = pd.read_csv(ifilename, sep='\t', dtype="object").set_index('Sample')

    create_barcode_file(df, ofilename)

if __name__ == '__main__':
   main()