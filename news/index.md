# Changelog

## fieldborders 1.1.0

- The California example is installed with the scenes of the odd months.
  The full monthly series of the four example windows and the
  TorchScript file of the PRUE B3 model are kept in a Zenodo record and
  downloaded on first use
  ([`fb_example_files()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_example_files.md),
  [`fb_prue_download()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_download.md))
  into the cache directory of the package
  ([`fb_cache_dir()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_cache_dir.md);
  [`fb_cache_clear()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_cache_dir.md)
  deletes it).
- [`fb_feature_set()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_feature_set.md)
  returns the bands and their normalised differences; the arguments
  `set` and `grammar`, which added indices from the svid package, were
  removed. Further features can be added as rows with an expression in
  the band names.
- [`fb_s2_monthly()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_s2_monthly.md)
  writes each month to disk as soon as it is read (into `dir`, or else a
  temporary folder), so that the memory it needs no longer grows with
  the number of months; larger areas can therefore be downloaded.
- [`fb_write_stack()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_write_stack.md)
  writes the scene identifiers of stacks from
  [`fb_s2_monthly()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_s2_monthly.md)
  to the index table.
- Functions with a `seed` argument restore the random number stream of
  the session on exit.
- The examples use the installed California window. The articles on
  training, mapping a new area, the gallery and the validation are on
  the documentation site.

## fieldborders 1.0.0

- First public release.
- Temporal boundary contrast (TBC): ranking of spectral features by
  their contrast across field borders
  ([`fb_rank_contrast()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_rank_contrast.md)),
  feature selection, edge and cropland models
  ([`fb_train()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_train.md)),
  edge and cropland maps
  ([`fb_tbc_maps()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_tbc_maps.md)).
- Fusion with deep-model probabilities
  ([`fb_fit_fusion()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_fit_fusion.md),
  [`fb_fuse()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_fuse.md));
  the Fields of The World PRUE B3 model runs in R through torch
  ([`fb_prue_download()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_download.md),
  [`fb_prue_predict()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_predict.md)).
- Field objects and polygons
  ([`fb_delineate()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_delineate.md),
  [`fb_polygons()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_polygons.md),
  [`fb_fields()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_fields.md)),
  threshold tuning
  ([`fb_tune()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_tune.md)).
- Monthly Sentinel-2 time series from a STAC catalogue
  ([`fb_s2_monthly()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_s2_monthly.md)).
- Object-level accuracy compatible with the Fields of The World
  benchmark
  ([`fb_evaluate()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_evaluate.md),
  [`fb_accuracy()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_accuracy.md),
  [`fb_bootstrap()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_bootstrap.md)).
- Pretrained models for California, California and Washington together,
  and the Fields of The World benchmark
  ([`fb_model_pretrained()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_model_pretrained.md)).
- Example data from California, Washington, Brazil and Iran
  ([`fb_example_stack()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_example_files.md)).
- Articles: getting started, training a model, mapping a new area from
  Sentinel-2, a gallery of fields in six farming regions, and the
  validation.
