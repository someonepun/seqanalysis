#!/bin/bash

# Change to the project root directory
cd "$(dirname "$0")/.."
echo "Now working in: $(pwd)"
# QC and Trimming Script

# Create output directories
mkdir -p results/fastqc_raw
mkdir -p results/fastqc_trimmed
mkdir -p results/fastp_trimmed
mkdir -p results/multiqc

echo "1. Checking for raw FASTQ files..."

# Check if any FASTQ files exist first
FASTQ_FILES=(data/raw_fastq/*.fastq.gz)
if [ ${#FASTQ_FILES[@]} -eq 1 ] && [ ! -f "${FASTQ_FILES[0]}" ]; then
    echo "ERROR: No FASTQ files found in data/raw_fastq/"
    echo "Files found in data/raw_fastq/:"
    ls -la data/raw_fastq/
    exit 1
fi

echo "Found ${#FASTQ_FILES[@]} FASTQ file(s)"
echo "2. Running FastQC on raw data..."
fastqc "${FASTQ_FILES[@]}" -o results/fastqc_raw

echo "3. Running fastp trimming..."
for FASTQ_FILE in "${FASTQ_FILES[@]}"; do
    BASE=$(basename "${FASTQ_FILE}" .fastq.gz)
    echo "Processing $BASE..."
    
    fastp \
    --in1 "$FASTQ_FILE" \
    --out1 "results/fastp_trimmed/${BASE}.trimmed.fastq.gz" \
    --html "results/fastp_trimmed/${BASE}_fastp.html" \
    --json "results/fastp_trimmed/${BASE}_fastp.json" \
    --qualified_quality_phred 20 \
    --length_required 30 \
    --thread 4
    
    if [ $? -ne 0 ]; then
        echo "ERROR: fastp failed for $BASE"
        exit 1
    fi
done

echo "4. Running FastQC on trimmed data..."
TRIMMED_FILES=(results/fastp_trimmed/*.trimmed.fastq.gz)
fastqc "${TRIMMED_FILES[@]}" -o results/fastqc_trimmed

echo "5. Generating MultiQC report..."
multiqc results/fastqc_raw/ results/fastqc_trimmed/ results/fastp_trimmed/ -o results/multiqc/

echo "QC and trimming completed successfully!"



#fastqc, fastp, multiqc commands

# # Run FastQC on raw data
# fastqc data/raw_fastq/*.fastq.gz -o results/fastqc_raw

# # Run MultiQC to combine ALL FastQC reports into one summary
# # multiqc results/fastqc_raw/ -o results/multiqc/


# # Run fastp trimming
# # Process each file
# for FASTQ_FILE in data/raw_fastq/*.fastq.gz; do
#     BASE=$(basename ${FASTQ_FILE} .fastq.gz)
#     echo "Processing $BASE..."
    
#     fastp \
#     --in1 "$FASTQ_FILE" \
#     --out1 "results/fastp_trimmed/${BASE}.trimmed.fastq.gz" \
#     --html "results/fastp_trimmed/${BASE}_fastp.html" \
#     --json "results/fastp_trimmed/${BASE}_fastp.json" \
#     --qualified_quality_phred 20 \
#     --length_required 30 \
#     --thread 4
# done

# # Run FastQC again on cleaned data
# fastqc results/fastp_trimmed/*.trimmed.fastq.gz -o results/fastqc_trimmed

# # Generate combined report
# multiqc results/fastqc_raw/ results/fastqc_trimmed/ results/fastp_trimmed/ -o results/multiqc/



# RAW FASTQ FILES (dirty)
#     ↓
# FASTQC → generates quality report
#     ↓
# fastp → uses report to clean data
#     ↓
# CLEANED FASTQ FILES (ready for alignment)



