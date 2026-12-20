# fieldborders 1.1.0

* The California example is installed with the scenes of the odd months. The full monthly
  series of the four example windows and the TorchScript file of the PRUE B3 model are kept
  in a Zenodo record and downloaded on first use (`fb_example_files()`,
  `fb_prue_download()`) into the cache directory of the package (`fb_cache_dir()`;
  `fb_cache_clear()` deletes it).
* `fb_feature_set()` returns the bands and their normalised differences; the arguments `set`
  and `grammar`, which added indices from the svid package, were removed. Further features
  can be added as rows with an expression in the band names.
* `fb_s2_monthly()` writes each month to disk as soon as it is read (into `dir`, or else a
  temporary folder), so that the memory it needs no longer grows with the number of months;
  larger areas can therefore be downloaded.
* `fb_write_stack()` writes the scene identifiers of stacks from `fb_s2_monthly()` to the
  index table.
* Functions with a `seed` argument restore the random number stream of the session on exit.
* The examples use the installed California window. The articles on training, mapping a new
  area, the gallery and the validation are on the documentation site.

# fieldborders 1.0.0

* First public release.
* Temporal boundary contrast (TBC): ranking of spectral features by their contrast across
  field borders (`fb_rank_contrast()`), feature selection, edge and cropland models
  (`fb_train()`), edge and cropland maps (`fb_tbc_maps()`).
* Fusion with deep-model probabilities (`fb_fit_fusion()`, `fb_fuse()`); the Fields of The
  World PRUE B3 model runs in R through torch (`fb_prue_download()`, `fb_prue_predict()`).
* Field objects and polygons (`fb_delineate()`, `fb_polygons()`, `fb_fields()`), threshold
  tuning (`fb_tune()`).
* Monthly Sentinel-2 time series from a STAC catalogue (`fb_s2_monthly()`).
* Object-level accuracy compatible with the Fields of The World benchmark
  (`fb_evaluate()`, `fb_accuracy()`, `fb_bootstrap()`).
* Pretrained models for California, California and Washington together, and the Fields of
  The World benchmark (`fb_model_pretrained()`).
* Example data from California, Washington, Brazil and Iran (`fb_example_stack()`).
* Articles: getting started, training a model, mapping a new area from Sentinel-2, a
  gallery of fields in six farming regions, and the validation.
