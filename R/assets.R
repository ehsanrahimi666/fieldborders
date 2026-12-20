# Files too large to be installed with the package: the TorchScript export of the Fields of The
# World PRUE model and the full example windows. They are kept in a Zenodo record and downloaded
# on first use into the cache directory of the package, where their MD5 checksums are verified.
zenodo_record <- "25435049"
assets <- data.frame(
  key = c("prue_b3_ccby_torchscript.pt", "california.zip", "washington.zip", "brazil.zip", "moghan.zip"),
  md5 = c("259cdd3c1fc5c184b7f564c9901f0056", "4f3105d7c0e37033264ce71f1f7df225", "991012c950a5eee7dc2beeb7c2a0a427",
          "873a3ed8cc660b8bbcc089434525d4e7", "20450f122b899ca9d87a0c1c3dab3b54"),
  stringsAsFactors = FALSE
)

asset_url <- function(key) sprintf("https://zenodo.org/records/%s/files/%s?download=1", zenodo_record, key)

#' Cache directory of the package
#'
#' The PRUE model file ([fb_prue_download()]) and the example windows that are not
#' installed with the package ([fb_example_files()]) are downloaded on first use into the
#' user cache directory of the package, `tools::R_user_dir("fieldborders", "cache")`.
#' `fb_cache_dir()` returns this directory and `fb_cache_clear()` deletes it with its
#' content.
#'
#' @param ask Ask for confirmation before deleting (the default in interactive sessions).
#' @return `fb_cache_dir()`: the path of the directory. `fb_cache_clear()`: invisibly,
#'   `TRUE` if the directory was deleted.
#' @examples
#' fb_cache_dir()
#' @export
fb_cache_dir <- function() tools::R_user_dir("fieldborders", "cache")

#' @rdname fb_cache_dir
#' @export
fb_cache_clear <- function(ask = interactive()) {
  d <- fb_cache_dir()
  if (!dir.exists(d)) return(invisible(FALSE))
  if (ask && !isTRUE(utils::askYesNo(paste0("Delete ", d, " and its content?")))) return(invisible(FALSE))
  invisible(unlink(d, recursive = TRUE) == 0L)
}

# Path of a verified copy of an asset in dir, downloaded if needed. Stops with an informative
# message if the file cannot be downloaded or its checksum differs.
fetch_asset <- function(key, dir = fb_cache_dir(), url = asset_url(key), overwrite = FALSE, quiet = FALSE) {
  md5 <- assets$md5[match(key, assets$key)]
  if (is.na(md5)) stop("unknown file ", key)
  f <- file.path(dir, key)
  if (!overwrite && file.exists(f) && identical(unname(tools::md5sum(f)), md5)) return(f)
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  old <- options(timeout = max(900, getOption("timeout")))
  on.exit(options(old), add = TRUE)
  tmp <- paste0(f, ".part")
  on.exit(unlink(tmp), add = TRUE)
  ok <- tryCatch(utils::download.file(url, tmp, mode = "wb", quiet = quiet) == 0L,
                 error = function(e) FALSE, warning = function(w) FALSE)
  if (!ok) {
    stop("could not download ", key, " from ", url, "; check the internet connection or download the file ",
         "into ", dir, call. = FALSE)
  }
  if (!identical(unname(tools::md5sum(tmp)), md5)) {
    stop("the downloaded file ", key, " is incomplete or altered (its MD5 checksum differs); try again",
         call. = FALSE)
  }
  file.rename(tmp, f)
  f
}
