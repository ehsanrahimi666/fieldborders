test_that("functions with a seed give the same result and leave the session's random numbers unchanged", {
  e <- example_setup()
  set.seed(42)
  a <- stats::runif(3)
  set.seed(42)
  rk <- fb_rank_contrast(e$stack, e$ref, n_pairs = 300, seed = 3)
  b <- stats::runif(3)
  expect_identical(a, b)
  rk2 <- fb_rank_contrast(e$stack, e$ref, n_pairs = 300, seed = 3)
  expect_identical(rk$ranking, rk2$ranking)
})

test_that("the cache directory is the user cache directory of the package", {
  expect_identical(fb_cache_dir(), tools::R_user_dir("fieldborders", "cache"))
})
