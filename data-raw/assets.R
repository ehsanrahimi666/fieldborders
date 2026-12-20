# Files of the Zenodo record of the package data: the TorchScript export of the Fields of The World
# PRUE EfficientNet-B3 model (CC-BY training data, release v3.1) and one zip archive per full example
# window (a folder named after the example with index.csv, the monthly images and clear masks, the
# PRUE probabilities, the FTW global field map and, for California, the reference fields).
# The archives are built with fixed file times and without extra attributes, so that rebuilding
# them gives the same MD5 checksums, which R/assets.R holds.
# Run from the package root:
#   Rscript data-raw/assets.R <folder with the four full example windows> <PRUE model file> <output folder>
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 3L)
src <- normalizePath(args[1], mustWork = TRUE)
model <- normalizePath(args[2], mustWork = TRUE)
out <- args[3]
dir.create(out, recursive = TRUE, showWarnings = FALSE)
out <- normalizePath(out)
names <- c("california", "washington", "brazil", "moghan")
Sys.setenv(TZ = "UTC")   # zip stores local times
stamp <- as.POSIXct("2026-01-01 00:00:00", tz = "UTC")

if (unname(tools::md5sum(model)) != "259cdd3c1fc5c184b7f564c9901f0056") stop("unexpected model file")
file.copy(model, file.path(out, "prue_b3_ccby_torchscript.pt"), overwrite = TRUE)
for (n in names) {
  stage <- file.path(tempdir(), "assets", n)
  unlink(dirname(stage), recursive = TRUE)
  dir.create(stage, recursive = TRUE)
  files <- sort(list.files(file.path(src, n)))
  stopifnot("index.csv" %in% files)
  file.copy(file.path(src, n, files), stage, copy.date = FALSE)
  Sys.setFileTime(c(file.path(stage, files), stage), stamp)
  z <- file.path(out, paste0(n, ".zip"))
  unlink(z)
  old <- setwd(dirname(stage))
  utils::zip(z, file.path(n, files), flags = "-X -q -9")
  setwd(old)
}
keys <- c("prue_b3_ccby_torchscript.pt", paste0(names, ".zip"))
tab <- data.frame(key = keys, bytes = file.size(file.path(out, keys)), md5 = unname(tools::md5sum(file.path(out, keys))))
utils::write.csv(tab, file.path(out, "assets.csv"), row.names = FALSE)
print(tab)
