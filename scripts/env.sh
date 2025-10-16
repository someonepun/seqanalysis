# Install mamba if you don't have it (in your base environment)
conda install -c conda-forge mamba -y

# Create the environment and install all tools at once for efficiency
mamba create -n rnaseq -c conda-forge -c bioconda \
    python=3.9 \
    r-base=4.1 \
    r-essentials \
    jupyter \
    wget \
    sra-tools \
    fastqc \
    fastp \
    multiqc \
    star \
    samtools \
    deeptools \
    salmon \
    gatk4 \
    subread \       # For featureCounts, used for read counting
    bioconductor-deseq2 \
    bioconductor-tximport \
    bioconductor-ensembldb \
    bioconductor-annotationdbi \
    r-ggplot2 \
    r-dplyr \
    r-pheatmap \
    r-irkernel -y


#if version diff cause error for multiqc
mamba install -c bioconda multiqc --channel-priority flexible -y


# Activate the environment
conda activate rnaseq

# Register the R kernel with Jupyter so it appears as an option
R -e "IRkernel::installspec(name = 'rnaseq-r', displayname = 'R (rnaseq env)')"