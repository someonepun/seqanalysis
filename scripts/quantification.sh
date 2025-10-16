#salmon and featureCounts commands


# Create directories for next steps
mkdir -p results/salmon_quant
mkdir -p results/featurecounts

# Check if your reference transcriptome is ready
ls -la data/ref_genome/Homo_sapiens.GRCh38.cdna.all.fa

# Check if alignment is working
ls -la results/star_align/

# Look at the log files to monitor progress
tail -f results/star_align/ERR571793_Log.out



# results/star_align/
# ├── ERR571793_Aligned.sortedByCoord.out.bam    # Main alignment file
# ├── ERR571793_Log.final.out                    # Alignment statistics
# ├── ERR571793_ReadsPerGene.out.tab            # Gene counts
# ├── ERR571794_Aligned.sortedByCoord.out.bam
# ├── ERR571794_Log.final.out
# └── ERR571794_ReadsPerGene.out.tab