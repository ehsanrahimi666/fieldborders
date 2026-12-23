## Test environments

* Local: Ubuntu 24.04.5 LTS, R 4.6.2
* GitHub Actions: ubuntu-latest, macos-latest and windows-latest, R release

## R CMD check results

0 errors | 0 warnings | 1 note

* This is a new submission.

The local check gave two further NOTEs that come from the local setup: the non-portable
compiler flag `-mno-omit-leaf-frame-pointer`, which is set in the Makeconf of the Ubuntu
build of R (the package has no Makevars), and the skipped HTML validation, because HTML Tidy
is not installed.

## Downloaded files

The TorchScript file of the PRUE deep model (54 MB) and the full example data are not part
of the package. On first use they are downloaded from the Zenodo record
https://doi.org/10.5281/zenodo.25435049, checked against their MD5 sums and kept in
`tools::R_user_dir("fieldborders", "cache")`; `fb_cache_clear()` removes them. The
examples, tests and vignette use the data installed with the package: examples that
download are in `\dontrun{}`, and tests that download are skipped on CRAN.
