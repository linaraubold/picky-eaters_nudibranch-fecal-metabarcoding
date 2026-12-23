# Install packages and load libraries

library(devtools)
install_github("biometry/bipartite/bipartite")
# Enter one or more numbers, or an empty line to skip updates: 1 (to update all packages)

install.packages("bipartite")
library(bipartite)
library(viridis)

# Load the table with relative read abundances of each phylum for each species. Enter your respective path to 01_phylum.csv (file available at https://zenodo.org/records/25569991)

phylum <- read.csv("/path/to/01_phylum.csv", row.names = 1, check.names = FALSE)

phylum_mat <- as.matrix(phylum)

plotweb(phylum_mat[rev(rownames(phylum_mat)), ],
        horizontal = TRUE,
        curved_links = TRUE,
        lower_italic = TRUE,
        lower_color = viridis(nrow(phylum_mat)),
        link_color = "lower")
