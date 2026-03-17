# Git Commands to Push Nextflow Pipeline

## Step 1: Create and Switch to New Branch
```bash
cd starrseq_ML
git checkout -b seqera-ai/20260317-140858-nextflow-dsl2-conversion
```

## Step 2: Add All New Pipeline Files
```bash
# Add core files
git add main.nf nextflow.config nextflow_schema.json
git add README.md FILE_INVENTORY.md COMPLETION_SUMMARY.md

# Add workflows and modules
git add workflows/
git add modules/local/

# Add configuration
git add conf/

# Add assets
git add assets/

# Add R scripts
git add bin/
```

## Step 3: Commit with Descriptive Message
```bash
git commit -m "Convert Bpipe pipeline to Nextflow DSL2

- Created 22 process modules for all pipeline steps
- Implemented STARR-seq and CapSTARR-seq workflows
- Added comprehensive configuration (base.config, modules.config)
- Included Wave-ready container directives for all tools
- Created R scripts for TPM, DESeq2, and fold-change analysis
- Added input validation schemas and MultiQC config
- Comprehensive documentation and examples
- All code passes 'nextflow lint' with 0 errors

Major components:
- QC: FastQC, FastQ Screen, MultiQC
- Alignment: Bowtie2, Samtools filtering
- Duplicate handling: Picard MarkDuplicates, Samtools rmdup
- Peak calling: MACS2, STARRPeaker
- RNA-seq: featureCounts, TPM calculation
- Differential analysis: DESeq2, fold-change methods
- Coverage: deepTools bamCoverage
- Additional QC: Insert size, PhantomPeak, dupRadar"
```

## Step 4: Push to GitHub
```bash
git push origin seqera-ai/20260317-140858-nextflow-dsl2-conversion
```

## Step 5: Create Pull Request (Optional)
After pushing, go to your GitHub repository and you'll see a button to create a Pull Request from the new branch.

---

## Files Being Added

### Core (6 files)
- main.nf
- nextflow.config
- nextflow_schema.json
- README.md
- FILE_INVENTORY.md
- COMPLETION_SUMMARY.md

### Configuration (2 files)
- conf/base.config
- conf/modules.config

### Assets (3 files)
- assets/multiqc_config.yaml
- assets/samplesheet_example.csv
- assets/schema_input.json

### R Scripts (3 files)
- bin/calculate_tpm.R
- bin/deseq2_analysis.R
- bin/capstarrseq_foldchange.R

### Workflows (2 files)
- workflows/starrseq.nf
- workflows/capstarrseq.nf

### Modules (22 files)
All in modules/local/:
- fastqc.nf
- fastq_screen.nf
- cutadapt.nf
- bowtie2_align.nf
- samtools_sort.nf
- samtools_index.nf
- filter_bowtie2_unique.nf
- picard_markduplicates.nf
- samtools_rmdup.nf
- dupradar.nf
- deeptools_bamcoverage.nf
- macs2_callpeak.nf
- starrpeaker_procbam.nf
- starrpeaker_callpeak.nf
- subread_featurecounts.nf
- filter2htseq.nf
- calculate_tpm.nf
- deseq2_differential.nf
- capstarrseq_foldchange.nf
- picard_collectinsertsize.nf
- phantompeakqualtools.nf
- multiqc.nf

**Total: 38 new files**

---

## After Pushing

### Clone the Branch
```bash
git clone <your-repo-url> -b seqera-ai/20260317-140858-nextflow-dsl2-conversion
```

### Or Switch to Branch in Existing Clone
```bash
git fetch origin
git checkout seqera-ai/20260317-140858-nextflow-dsl2-conversion
```

---

## Verify Pipeline
```bash
cd starrseq_ML
nextflow lint .
nextflow run main.nf --help
```
