# Get Metadata from ENA

# First, navigate to the correct directory
cd ~/rnaseq_analysis_niraj/data/metadata


    wget -O prjeb6899_metadata.tsv "https://www.ebi.ac.uk/ena/portal/api/filereport?accession=PRJEB6899&result=read_run&fields=run_accession,sample_accession,sample_title,library_layout,fastq_ftp,fastq_md5&format=tsv"
    head prjeb6899_metadata.tsv


#--------------------------------------------------------------------------------------------------------
#--------------------------------------------------------------------------------------------------------



# second, navigate to the correct directory
cd ~/rnaseq_analysis_niraj/data/raw_fastq

# 1. Experimental Breast Cancer Data
    wget -c ftp.sra.ebi.ac.uk/vol1/fastq/ERR571/ERR571794/ERR571794.fastq.gz
    wget -c ftp.sra.ebi.ac.uk/vol1/fastq/ERR571/ERR571793/ERR571793.fastq.gz



#--------------------------------------------------------------------------------------------------------
#--------------------------------------------------------------------------------------------------------


# Third, navigate to the correct directory
cd ~/rnaseq_analysis_niraj/data/ref_genome

# 2. Human Reference Genome
    # Download and uncompress the reference genome (FASTA)
    wget ftp://ftp.ensembl.org/pub/release-104/fasta/homo_sapiens/dna/Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz
    gunzip Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz

    # Download and uncompress the gene annotation (GTF)
    wget -c ftp://ftp.ensembl.org/pub/release-104/gtf/homo_sapiens/Homo_sapiens.GRCh38.104.gtf.gz
    gunzip Homo_sapiens.GRCh38.104.gtf.gz

    # Download the transcriptome (CDNA) for Salmon
    wget -c ftp://ftp.ensembl.org/pub/release-104/fasta/homo_sapiens/cdna/Homo_sapiens.GRCh38.cdna.all.fa.gz
    gunzip Homo_sapiens.GRCh38.cdna.all.fa.gz