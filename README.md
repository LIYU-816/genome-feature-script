# Genome feature calculation script

This repository contains the custom script used to calculate fundamental genomic characteristics (genome size, GC content, scaffold number, N50, and N90) for *Lentilactobacillus diolivorans* genome assemblies.

## Contents

| Script | Description |
|---|---|
| `statFASTA.pl` | Calculates genome size, GC content, scaffold number, N50, and N90 from a genome assembly (FASTA). |

## Requirements

- Perl (v5.26 or later)

## Usage

```bash
perl statFASTA.pl assembly.fasta > genome_features.txt
