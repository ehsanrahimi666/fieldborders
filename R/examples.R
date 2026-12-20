#' Example data
#'
#' Sentinel-2 time series of four agricultural landscapes (for each month, the scene with
#' the fewest invalid pixels in the tile that holds the window; ten bands, resampled to the
#' Fields of The World grid of about 5 m), with the output of the PRUE deep model for the
#' same window ([fb_prue_predict()] on the example stack), the Fields of The World global
#' field map of the same year where available, and reference field polygons where their
#' licence allows redistribution:
#'
#' * `"california"`: Colusa County, Sacramento Valley, USA, 2024: rice, orchards and
#'   row crops. Reference fields from the California Department of Water Resources
#'   Statewide Crop Mapping 2024 (CC0-1.0). PRUE months March and July.
#' * `"washington"`: Columbia Basin, Washington, USA, 2024: centre-pivot and rectangular
#'   irrigated fields. PRUE months March and July.
#' * `"brazil"`: Tocantins, Brazil, season July 2019 to June 2020: large summer-crop
#'   fields in the Cerrado. PRUE months September and January.
#' * `"moghan"`: Moghan plain, Ardabil, Iran, 2024: narrow strip fields. PRUE months March
#'   and July.
#'
#' The windows are 192 x 192 pixels (about 1 km across; 160 x 160 pixels for `"moghan"`)
#' and lie in tiles that were not used to fit or tune the pretrained models. The California
#' example is installed with the package with the scenes of the odd months (January to
#' November). The full monthly series of all four examples are kept in the Zenodo record of
#' the package data (\doi{10.5281/zenodo.25435049}); the windows of `"washington"`,
#' `"brazil"` and `"moghan"`, and the full California series (`full = TRUE`), are
#' downloaded into the cache directory ([fb_cache_dir()]) on first use.
#'
#' Contains modified Copernicus Sentinel data 2019, 2020 and 2024. The FTW global
#' field map is licensed CC-BY-4.0 (Fields of The World).
#'
#' @param name Example name, one of `fb_example_names()`.
#' @param full Use the full monthly series of the California example instead of the
#'   installed one; the other examples always have their full series.
#' @return `fb_example_files()`: a list with the image and clear-mask files, the dates,
#'   and the paths of the reference fields (`fields`), PRUE probabilities (`prue`) and
#'   FTW map (`ftw`); missing items are `NULL`. `fb_example_stack()`: an `fb_stack`.
#'   `fb_example_bands()`: the band names of the example images. `fb_example_names()`:
#'   the example names.
#' @examples
#' fb_example_names()
#' s <- fb_example_stack("california")
#' s
#' fb_plot_rgb(s, date = "2024-07-27")
#' str(fb_example_files("california"))
#' \dontrun{
#' # downloads the Washington window (about 5 MB) on first use
#' w <- fb_example_stack("washington")
#' fb_plot_rgb(w, date = 7)
#' }
#' @export
fb_example_files <- function(name = fb_example_names(), full = FALSE) {
  name <- match.arg(name)
  d <- if (name == "california" && !full) system.file("extdata", name, package = "fieldborders") else example_dir(name)
  if (!nzchar(d)) stop("example data not found")
  idx <- utils::read.csv(file.path(d, "index.csv"), stringsAsFactors = FALSE)
  opt <- function(f) { p <- file.path(d, f); if (file.exists(p)) p else NULL }
  list(images = file.path(d, idx$image), clear = file.path(d, idx$clear), dates = as.Date(idx$date),
       fields = opt("fields.gpkg"), prue = opt("prue_b3.tif"), ftw = opt("ftw_global.gpkg"))
}

#' @rdname fb_example_files
#' @export
fb_example_stack <- function(name = fb_example_names(), full = FALSE) {
  f <- fb_example_files(match.arg(name), full = full)
  fb_read_stack(f$images, bands = fb_example_bands(), dates = f$dates, clear = f$clear)
}

# Directory of a full example window in the cache, downloaded and unpacked on first use. The
# archive holds one folder named after the example; it is unpacked into a temporary folder and
# moved into place only when complete.
example_dir <- function(name) {
  root <- file.path(fb_cache_dir(), "examples")
  d <- file.path(root, name)
  if (file.exists(file.path(d, "index.csv"))) return(d)
  z <- fetch_asset(paste0(name, ".zip"))
  on.exit(unlink(z), add = TRUE)
  tmp <- tempfile("unpack", tmpdir = root)
  dir.create(tmp, recursive = TRUE)
  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
  utils::unzip(z, exdir = tmp)
  if (!file.exists(file.path(tmp, name, "index.csv"))) stop("the archive ", basename(z), " does not hold the example ", name)
  if (dir.exists(d)) unlink(d, recursive = TRUE)
  if (!file.rename(file.path(tmp, name), d)) stop("could not move the example into ", d)
  d
}

#' @rdname fb_example_files
#' @export
fb_example_bands <- function() c("B02", "B03", "B04", "B05", "B06", "B07", "B08", "B8A", "B11", "B12")

#' @rdname fb_example_files
#' @export
fb_example_names <- function() c("california", "washington", "brazil", "moghan")
