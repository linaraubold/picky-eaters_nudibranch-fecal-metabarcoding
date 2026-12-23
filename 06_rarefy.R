# load libraries

library(vegan)
library(readr)

#load data; files provided at https://zenodo.org/records/25569991

phyB <- read_csv("/path/to/PHY_berghia-wt.csv")
phyS <- read_csv("/path/to/PHY_spurilla.csv")
phyC <- read_csv("/path/to/PHY_corambe.csv")
esvB <- read_csv("/path/to/ESV_berghia-wt.csv")
esvS <- read_csv("/path/to/ESV_spurilla.csv")
esvC <- read_csv("/path/to/ESV_corambe.csv")

spec_accum_phyB <- specaccum(phyB [, -1])
spec_accum_phyS <- specaccum(phyS [, -1])
spec_accum_phyC <- specaccum(phyC [, -1])
spec_accum_esvB <- specaccum(esvB [, -1])
spec_accum_esvS <- specaccum(esvS [, -1])
spec_accum_esvC <- specaccum(esvC [, -1])

# ESVs

par(mar = c(5, 5.5, 3, 1))
ymaxP <- max(75)
xmaxP <- max(14)
plot(spec_accum_esvB, ci.type = "poly", border = NA, col = "orchid4", ci.col = adjustcolor("orchid4", 0.2), lwd = 4, xlim = c(1, xmaxP), ylim = c(0, ymaxP), xlab = "# Samples", ylab = "# ESVs", main = "ESV accumulation by Sample", cex.lab = 2.4, cex.axis = 2, cex.main = 2.6, MARGIN = 1.5)
plot(spec_accum_esvC, add = TRUE, ci.type = "poly", border = NA, col = "gold1", ci.col = adjustcolor("gold1", 0.2), lwd = 4)
plot(spec_accum_esvS, add = TRUE, ci.type = "poly", border = NA, col = "#6DCD59FF", ci.col = adjustcolor("#6DCD59FF", 0.2), lwd = 4)
legend("bottomright", legend = c("Corambe obscura", "Spurilla dupontae", "Berghia stephanieae"), col = c("gold1", "#6DCD59FF", "orchid4"), lwd = 4, text.font = 3, cex = 1.5, y.intersp = 0.6, x.intersp = 0.7, seg.len = 0.8, text.width = strwidth("Berghia stephanieae") * 1)


# PHYLA

par(mar = c(5, 5.5, 3, 1))
ymaxP <- max(14)
xmaxP <- max(14)
plot(spec_accum_phyB, ci.type = "poly", border = NA, col = "orchid4", ci.col = adjustcolor("orchid4", 0.2), lwd = 4, xlim = c(1, xmaxP), ylim = c(0, ymaxP), xlab = "# Samples", ylab = "# Phyla", main = "Phylum accumulation by Sample", cex.lab = 2.4, cex.axis = 2, cex.main = 2.6, MARGIN = 1.5)
plot(spec_accum_phyC, add = TRUE, ci.type = "poly", border = NA, col = "gold1", ci.col = adjustcolor("gold1", 0.2), lwd = 4)
plot(spec_accum_phyS, add = TRUE, ci.type = "poly", border = NA, col = "#6DCD59FF", ci.col = adjustcolor("#6DCD59FF", 0.2), lwd = 4)
legend("bottomright", legend = c("Corambe obscura", "Spurilla dupontae", "Berghia stephanieae"), col = c("gold1", "#6DCD59FF", "orchid4"), lwd = 4, text.font = 3, cex = 1.5, y.intersp = 0.6, x.intersp = 0.7, seg.len = 0.8, text.width = strwidth("Berghia stephanieae") * 1)
