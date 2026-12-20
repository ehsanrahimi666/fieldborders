test_that("the default feature set holds the bands and all normalised differences", {
  fs <- fb_feature_set(fb_example_bands())
  expect_equal(nrow(fs), 10 + choose(10, 2))
  expect_true(all(c("band", "nd") %in% fs$type))
  X <- matrix(c(0.1, 0.3, 0.2, 0.4), 2)
  v <- fieldborders:::feature_matrix(fb_feature_set(c("B04", "B08")), X, 1, c("B04", "B08"))
  expect_equal(unname(v[, 3]), (X[, 1] - X[, 2]) / (X[, 1] + X[, 2] + 1e-4))
})

test_that("cropland variables include NDVI when red and near-infrared are present", {
  v <- fieldborders:::cropland_variables(c("B04", "B08", "B11"))
  expect_true(all(c("NDVI", "NDMI") %in% v$name))
  expect_false("NDSW" %in% v$name)
})

test_that("features given as expressions in band names are evaluated on reflectances", {
  defs <- data.frame(name = "EVI", type = "index",
                     expr = "2.5 * (B08 - B04) / (B08 + 6 * B04 - 7.5 * B02 + 1)")
  X <- matrix(c(0.05, 0.04, 0.08, 0.06, 0.30, 0.45), 2)
  v <- fieldborders:::feature_matrix(defs, X, 1, c("B02", "B04", "B08"))
  expect_equal(unname(v[, 1]), 2.5 * (X[, 3] - X[, 2]) / (X[, 3] + 6 * X[, 2] - 7.5 * X[, 1] + 1))
  expect_error(fb_feature_set(c("B04", "B04")), "distinct")
})
