#!/usr/bin/env bash
set -e

mkdir -p results figures
Rscript scripts/01_deseq2_airway.R
echo "Pipeline completed. Outputs saved in results/ and figures/."
