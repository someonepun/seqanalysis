#Commands to download from ENA & Ensembl

#!/bin/bash
# Description: Complete RNA-seq package installation script for conda/mamba
# Usage: bash env-install.sh

echo "================================================"
echo "RNA-seq Analysis Package Installation Script"
echo "================================================"

# Function to check if command succeeded
check_success() {
    if [ $? -eq 0 ]; then
        echo "✅ Success"
    else
        echo "❌ Failed"
        exit 1
    fi
}

# Create the base environment
echo -e "\n1. Creating base rnaseq environment..."
mamba create -n rnaseq python=3.9 r-base=4.1 -y
check_success

# Activate environment
echo -e "\n2. Activating rnaseq environment..."
conda activate rnaseq
check_success

# Group 1: Core utilities and QC tools
echo -e "\n3. Installing core utilities and QC tools..."
mamba install -c conda-forge -c bioconda \
    wget \
    sra-tools \
    fastqc \
    fastp \
    multiqc -y
check_success

# Group 2: Alignment and processing tools
echo -e "\n4. Installing alignment and processing tools..."
mamba install -c bioconda \
    star \
    samtools \
    subread -y
check_success

# Group 3: Quantification and analysis tools
echo -e "\n5. Installing quantification and analysis tools..."
mamba install -c bioconda \
    salmon \
    deeptools \
    gatk4 -y
check_success

# Group 4: Bioconductor core packages
echo -e "\n6. Installing Bioconductor packages..."
mamba install -c bioconda \
    bioconductor-deseq2 \
    bioconductor-tximport \
    bioconductor-ensembldb \
    bioconductor-annotationdbi -y
check_success

# Group 5: R visualization and utility packages
echo -e "\n7. Installing R visualization packages..."
mamba install -c conda-forge \
    r-ggplot2 \
    r-dplyr \
    r-pheatmap \
    r-irkernel -y
check_success

# Group 6: Jupyter and R essentials
echo -e "\n8. Installing Jupyter and R essentials..."
mamba install -c conda-forge \
    r-essentials \
    jupyter -y
check_success

# Verification step
echo -e "\n9. Verifying installation..."
echo -e "\n=== Checking key tool versions ==="

tools=("python" "R" "fastqc" "star" "samtools" "salmon")
for tool in "${tools[@]}"; do
    if command -v $tool &> /dev/null; then
        version=$($tool --version 2>/dev/null | head -n 1 || echo "version check failed")
        echo "✅ $tool: $version"
    else
        echo "❌ $tool: Not found"
    fi
done

echo -e "\n=== Checking R packages ==="
Rscript -e '
packages <- c("DESeq2", "tximport", "ensembldb", "AnnotationDbi", "ggplot2", "dplyr", "pheatmap")
for (pkg in packages) {
    if (requireNamespace(pkg, quietly = TRUE)) {
        cat("✅", pkg, ":", packageVersion(pkg), "\n")
    } else {
        cat("❌", pkg, ": Not installed\n")
    }
}
'

echo -e "\n=== Installation Summary ==="
conda list | wc -l | awk '{print "Total packages installed: " $1 - 1}'

echo -e "\n================================================"
echo "Installation completed! Use 'conda activate rnaseq' to start working."
echo "================================================"