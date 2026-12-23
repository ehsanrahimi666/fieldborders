# Rank spectral features by their temporal contrast across field borders

For pixel pairs centred on reference field boundaries (across pairs: the
two ends lie in different fields) and inside fields (within pairs),
every candidate feature is summarised by the temporal maximum and mean,
over dates clear at both ends, of `log(|f(p) - f(q)| + 1e-4)`. Features
are ranked by the area under the ROC curve (AUC) with which the temporal
maximum separates across from within pairs, averaged over strata.

## Usage

``` r
fb_rank_contrast(
  stacks,
  references,
  features = NULL,
  strata = NULL,
  n_pairs = 4000L,
  seed = 1L
)
```

## Arguments

- stacks:

  An `fb_stack` or a list of them (training tiles). For many tiles, list
  elements may be functions without arguments that return the stack;
  each tile is then loaded only while it is processed.

- references:

  A reference raster from
  [`fb_reference()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_reference.md)
  or a list of them, one per stack (or functions returning them).

- features:

  Candidate features from
  [`fb_feature_set()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_feature_set.md);
  by default the bands and all normalised differences of the first
  stack's bands.

- strata:

  Optional stratum label per stack; the AUC is averaged over strata.

- n_pairs:

  Maximum number of across and of within pairs per stack.

- seed:

  Random seed for pair sampling.

## Value

An object of class `fb_contrast` with `ranking` (data frame of features
with their AUC, by stratum and averaged) and the pair summaries used by
[`fb_train()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_train.md).

## Examples

``` r
s <- fb_example_stack("california")
f <- fb_example_files("california")
ref <- fb_reference(sf::st_read(f$fields, quiet = TRUE), s)
rk <- fb_rank_contrast(s, ref, n_pairs = 1000)
head(rk$ranking)
#>       feature type       auc   auc_all
#> 1         B08 band 0.9765294 0.9765294
#> 2 ND(B05,B08)   nd 0.9695882 0.9695882
#> 3 ND(B07,B08)   nd 0.9610588 0.9610588
#> 4 ND(B06,B08)   nd 0.9575882 0.9575882
#> 5 ND(B03,B08)   nd 0.9564706 0.9564706
#> 6 ND(B04,B08)   nd 0.9527353 0.9527353
fb_plot_ranking(rk, n = 15)
```
