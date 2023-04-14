from snakemake.utils import Paramspace
import pandas as pd
import os
import random


configfile: "config_CG2.yaml"

df = pd.read_csv(os.path.join(config["input_dir"],config["sample_sheet"]), sep='\t', dtype="object").set_index('Sample')
SAMPLES = df.index
SAMPLE = SAMPLES[0]



