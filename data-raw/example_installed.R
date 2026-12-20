# California example installed with the package (inst/extdata/california): the full California
# window with the scenes of the odd months (January to November). The PRUE probabilities, computed
# from the March and July scenes, the reference fields and the FTW map are those of the full window.
# Run from the package root:
#   Rscript data-raw/example_installed.R <folder of the full California window>
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 1L)
src <- normalizePath(args[1], mustWork = TRUE)
out <- file.path("inst", "extdata", "california")

idx <- utils::read.csv(file.path(src, "index.csv"), stringsAsFactors = FALSE)
keep <- as.integer(format(as.Date(idx$date), "%m")) %% 2L == 1L
if (sum(keep) != 6L || anyDuplicated(format(as.Date(idx$date[keep]), "%m"))) stop("one scene per odd month expected")
unlink(out, recursive = TRUE)
dir.create(out, recursive = TRUE)
files <- c(idx$image[keep], idx$clear[keep], "prue_b3.tif", "fields.gpkg", "ftw_global.gpkg")
stopifnot(all(file.copy(file.path(src, files), out)))
utils::write.csv(idx[keep, ], file.path(out, "index.csv"), row.names = FALSE)
tools::md5sum(file.path(out, c("index.csv", files)))
