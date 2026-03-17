# Download the Nextflow Pipeline

## Option 1: Download Archive (Recommended)

The complete pipeline is available as a compressed archive:

**File:** `starrseq_nextflow_pipeline.tar.gz` (22 KB)

This archive is located in this repository. To download:

1. Look for `starrseq_nextflow_pipeline.tar.gz` in the repository files
2. Click on it
3. Click the "Download" button

## Option 2: Clone the Repository

Clone this entire repository to get all the pipeline files:

```bash
git clone <repository-url>
cd starrseq_ML
```

## What's Included

- 22 process modules for all bioinformatics steps
- 2 workflows (STARR-seq and CapSTARR-seq)
- Complete configuration files
- R analysis scripts
- Documentation and examples

## Quick Start

After downloading and extracting:

```bash
# Extract the archive
tar -xzf starrseq_nextflow_pipeline.tar.gz
cd starrseq_ML

# Test the pipeline
nextflow run main.nf --help

# Run with your data
nextflow run main.nf \
  --input samplesheet.csv \
  --fasta genome.fa \
  --gtf annotation.gtf \
  --outdir results
```
