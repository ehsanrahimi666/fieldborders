#' Candidate spectral features
#'
#' Defines the per-date features whose temporal contrast across field borders is ranked
#' by [fb_rank_contrast()]: the bands and the normalised differences of all band pairs,
#' `(a - b) / (a + b + 1e-4)`. Further features can be added as rows with an R expression
#' in the band names.
#'
#' @param bands Band names of the stack (Sentinel-2 names such as `"B04"`).
#' @return A data frame with columns `name`, `expr` (an R expression in the band names)
#'   and `type` (`"band"` or `"nd"`).
#' @examples
#' fs <- fb_feature_set(c("B02", "B03", "B04", "B08"))
#' fs
#' # an additional index, the enhanced vegetation index, as an expression in band names
#' evi <- data.frame(name = "EVI", type = "index",
#'                   expr = "2.5 * (B08 - B04) / (B08 + 6 * B04 - 7.5 * B02 + 1)")
#' rbind(fs, evi)
#' @export
fb_feature_set <- function(bands) {
  if (!is.character(bands) || !length(bands) || anyDuplicated(bands)) stop("bands must be distinct band names")
  b <- data.frame(name = bands, expr = bands, type = "band")
  if (length(bands) < 2L) return(b)
  pr <- utils::combn(seq_along(bands), 2)
  nd <- data.frame(name = sprintf("ND(%s,%s)", bands[pr[1, ]], bands[pr[2, ]]),
                   expr = sprintf("(%s - %s) / (%s + %s + 1e-4)", bands[pr[1, ]], bands[pr[2, ]], bands[pr[1, ]], bands[pr[2, ]]),
                   type = "nd")
  rbind(b, nd)
}

# Values of features (rows of defs) for given rows of a block value matrix X (cells x
# dates*bands, dates outer) and one date m: a cells x features matrix.
feature_matrix <- function(defs, X, m, bands, rows = NULL) {
  nb <- length(bands)
  cols <- ((m - 1) * nb + 1):(m * nb)
  Xm <- if (is.null(rows)) X[, cols, drop = FALSE] else X[rows, cols, drop = FALSE]
  env <- stats::setNames(lapply(seq_len(nb), function(j) Xm[, j]), bands)
  out <- vapply(defs$expr, function(e) {
    v <- eval(str2lang(e), env)
    if (length(v) == 1L) v <- rep(v, nrow(Xm))
    as.numeric(v)
  }, numeric(nrow(Xm)))
  if (is.null(dim(out))) out <- matrix(out, nrow = nrow(Xm))
  colnames(out) <- defs$name
  out
}

# Per-pixel variables of the cropland model: bands plus NDVI, ND(B08,B11), ND(B11,B12) when
# the bands are available.
cropland_variables <- function(bands) {
  v <- data.frame(name = bands, expr = bands, type = "band")
  idx <- list(NDVI = c("B08", "B04"), NDMI = c("B08", "B11"), NDSW = c("B11", "B12"))
  for (nm in names(idx)) {
    ab <- idx[[nm]]
    if (all(ab %in% bands)) {
      v <- rbind(v, data.frame(name = nm, expr = sprintf("(%s - %s) / (%s + %s + 1e-4)", ab[1], ab[2], ab[1], ab[2]), type = "nd"))
    }
  }
  v
}

# Temporal statistics (10th, 50th, 90th percentile and SD over clear dates) of the
# cropland variables for the given cells of a block: a cells x (4 * variables) matrix.
cropland_features <- function(vars, blk, rows = NULL) {
  n <- if (is.null(rows)) nrow(blk$X) else length(rows)
  out <- list()
  for (k in seq_len(nrow(vars))) {
    A <- matrix(NA_real_, n, blk$M)
    for (m in seq_len(blk$M)) {
      v <- feature_matrix(vars[k, , drop = FALSE], blk$X, m, blk$bands, rows)[, 1]
      cl <- if (is.null(rows)) blk$C[, m] else blk$C[rows, m]
      v[!cl] <- NA_real_
      A[, m] <- v
    }
    st <- .row_stats_cpp(t(A), c(0.1, 0.5, 0.9))
    colnames(st) <- paste0(vars$name[k], c("_p10", "_p50", "_p90", "_sd"))
    out[[k]] <- st
  }
  do.call(cbind, out)
}
