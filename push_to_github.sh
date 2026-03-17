#!/bin/bash
# Quick script to push Nextflow pipeline to GitHub

set -e

BRANCH_NAME="seqera-ai/20260317-140858-nextflow-dsl2-conversion"

echo "🌿 Creating and switching to branch: $BRANCH_NAME"
git checkout -b "$BRANCH_NAME"

echo "📦 Adding all Nextflow pipeline files..."
git add main.nf nextflow.config nextflow_schema.json
git add README.md FILE_INVENTORY.md COMPLETION_SUMMARY.md
git add workflows/ modules/local/ conf/ assets/ bin/

echo "✅ Files staged for commit"
git status --short

echo ""
echo "💾 Committing changes..."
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

echo ""
echo "🚀 Pushing to GitHub..."
git push origin "$BRANCH_NAME"

echo ""
echo "✅ Success! Pipeline pushed to branch: $BRANCH_NAME"
echo ""
echo "📋 Next steps:"
echo "  1. Go to your GitHub repository"
echo "  2. You'll see a button to create a Pull Request"
echo "  3. Review the changes and merge when ready"
echo ""
echo "🔗 Clone this branch with:"
echo "  git clone <your-repo-url> -b $BRANCH_NAME"
