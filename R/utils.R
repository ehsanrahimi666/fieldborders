# Sets the random seed for the rest of the calling function and restores the random number
# stream of the session when that function returns, so that results are reproducible without
# changing the user's stream. Later calls in the same function only set the seed.
local_seed <- function(seed, frame = parent.frame()) {
  if (!exists(".fb_seed_restore", envir = frame, inherits = FALSE)) {
    old <- get0(".Random.seed", envir = globalenv(), inherits = FALSE)
    assign(".fb_seed_restore", TRUE, envir = frame)
    do.call(on.exit, list(as.call(list(restore_seed, old)), add = TRUE), envir = frame)
  }
  set.seed(seed)
}

restore_seed <- function(old) {
  if (is.null(old)) {
    if (exists(".Random.seed", envir = globalenv(), inherits = FALSE)) rm(".Random.seed", envir = globalenv())
  } else {
    assign(".Random.seed", old, envir = globalenv())
  }
}
