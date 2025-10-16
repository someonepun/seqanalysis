#STAR genome index and alignment commands



# Build the genome index
STAR --runThreadN 2 \
    --runMode genomeGenerate \
    --genomeDir results/star_index \
    --genomeFastaFiles data/ref_genome/Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    --sjdbGTFfile data/ref_genome/Homo_sapiens.GRCh38.104.gtf \
    --sjdbOverhang 99 \
    --genomeSAsparseD 3 \
    --genomeSAindexNbases 12 \
    --limitGenomeGenerateRAM 14000000000 



# Status it shows while building genome index
# Sep 12 15:42:31 ..... started STAR run
# Sep 12 15:42:31 ... starting to generate Genome files
# Sep 12 15:43:22 ..... processing annotations GTF
# Sep 12 15:43:48 ... starting to sort Suffix Array. This may take a long time...
# Sep 12 15:43:54 ... sorting Suffix Array chunks and saving them to disk...
# Sep 12 16:14:12 ... loading chunks from disk, packing SA...
# Sep 12 16:15:25 ... finished generating suffix array
# Sep 12 16:15:25 ... generating Suffix Array index
# Sep 12 16:16:31 ... completed Suffix Array index
# Sep 12 16:16:34 ..... inserting junctions into the genome indices
# Sep 12 16:32:41 ... writing Genome to disk ...
# Sep 12 16:33:01 ... writing Suffix Array to disk ...
# Sep 12 16:33:42 ... writing SAindex to disk
# Sep 12 16:33:43 ..... finished successfully


#Align reads
# Align reads from COMPRESSED .fastq.gz files - SINGLE-END
# Using GUnzip not zcat - zcat is causing error in mac

for TRIMMED_FILE in results/fastp_trimmed/*.trimmed.fastq.gz; do
    BASE=$(basename "${TRIMMED_FILE}" .trimmed.fastq.gz)
    echo "Aligning $BASE..."

    STAR --runThreadN 4 \
    --genomeDir results/star_index \
    --readFilesIn "$TRIMMED_FILE" \
    --readFilesCommand "gunzip -c" \
    --outFileNamePrefix results/star_align/${BASE}_ \
    --outSAMtype BAM SortedByCoordinate \
    --quantMode GeneCounts \
    --limitBAMsortRAM 12000000000
done