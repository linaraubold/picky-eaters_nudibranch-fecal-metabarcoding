# picky-eaters_nudibranch-fecal-metabarcoding
This repository contains the scripts and commands used for the analysis of DNA metabarcoding data derived form nudibranch fecal samples (Raubold et al., under review).

## Filtering metabarcoding sequences for human reads
Performed using BBduk in BBTools v. 40.06:
<pre><code>
  follow instructions in 00_bbduk.txt
</code></pre>  

## Quality filtering of metabarcoding reads and ESV table generation
Performed using Apscale version 4.3.0:
<pre><code>
  follow instructions in 01_apscale_create.txt
  follow instructions in 02_apscale_analysis.txt
</code></pre>

## Taxonomic assignments of identified ESVs
Performed using BOLDigger3 version 3.0.0:
<pre><code>
   follow instructions in 03_boldigger3.txt
</code></pre>

## Downstream filtering and visialization of metabarcoding data in Figures 3-5
Performed using TaxonTableTools2 version 2.3.0:
<pre><code>
  follow instructions in 04_taxontabletools2.txt
</code></pre>

## Visualization of bipartite network in Figure 2A
Performed in R Studio with R verision 4.4.1 [R bipartite]:
<pre><code>
  source("path/to/05_bipartite.R")
</code></pre>

## Accumulation curves in Figures 2B-2C
Performed with R Studio with R verision 4.4.1 [R vegan]:
<pre><code>
   source("path/to/06_rarefy.R")
</code></pre>


## Citation
Raubold LM, Lopez-Anido RN, Layton KKS, Rodríguez E, Ahn ER, & Goodheart JAG (2026). Picky eaters? Exploring dietary specificity in nudibranch gastropods through dietary DNA metabarcoding. [Under review]

