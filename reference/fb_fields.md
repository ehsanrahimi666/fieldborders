# Field boundaries in one step

Runs the complete workflow on a stack: TBC edge and cropland maps from a
model, optional fusion with deep-model probabilities, field objects and
polygons.

## Usage

``` r
fb_fields(
  stack,
  model = fb_model_pretrained("general"),
  dl = NULL,
  fusion = if (is.null(dl)) NULL else fb_model_pretrained("general", "fusion"),
  thresholds = NULL,
  polygons = TRUE,
  threads = 1L
)
```

## Arguments

- stack:

  An `fb_stack`.

- model:

  An `fb_model` (default: the pretrained `"general"` model).

- dl:

  Optional deep-model probabilities (`background`, `field`, `boundary`),
  for example from
  [`fb_prue_predict()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_predict.md),
  on the grid of `stack`.

- fusion:

  An `fb_fusion` model, used when `dl` is given (default: the pretrained
  `"general"` fusion).

- thresholds:

  Delineation thresholds; by default those stored with the model (or the
  fusion, when `dl` is given).

- polygons:

  Return polygons as well as rasters.

- threads:

  Number of threads for the cropland model.

## Value

A list with `maps` (edge and cropland), `fields` (field objects) and, if
requested, `polygons` (`sf`).

## Examples

``` r
s <- fb_example_stack("california")
res <- fb_fields(s)
res$polygons
#> Simple feature collection with 10 features and 6 fields
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: -121.9666 ymin: 39.03996 xmax: -121.9562 ymax: 39.05034
#> Geodetic CRS:  WGS 84
#>    field_id   area_ha perimeter_m compactness mean_edge mean_cropland
#> 1         1 10.753944   4727.5110  0.06046618 0.2443226     0.7525197
#> 2         2  1.616095    881.2579  0.26149935 0.3821666     0.7153128
#> 3         6  2.255983    831.4389  0.41009557 0.4852317     0.8524874
#> 4         7  7.617536   1857.9424  0.27730640 0.2982415     0.7566224
#> 5         8  8.978757   2577.4940  0.16983638 0.3593764     0.8083013
#> 6         9  2.637589    716.7135  0.64524666 0.3453978     0.8982723
#> 7        13  2.443895   1471.1032  0.14190778 0.8171098     0.7808453
#> 8        16 10.835359   2287.7401  0.26015956 0.3480372     0.8725874
#> 9        17  8.866692   1436.2219  0.54016740 0.2315641     0.8689968
#> 10       18 13.498634   1991.7223  0.42760434 0.3277561     0.8991759
#>                          geometry
#> 1  POLYGON ((-121.9666 39.0503...
#> 2  POLYGON ((-121.9666 39.0478...
#> 3  POLYGON ((-121.966 39.0412,...
#> 4  POLYGON ((-121.9638 39.0481...
#> 5  POLYGON ((-121.9636 39.0446...
#> 6  POLYGON ((-121.961 39.04142...
#> 7  POLYGON ((-121.9621 39.0447...
#> 8  POLYGON ((-121.9577 39.0502...
#> 9  POLYGON ((-121.9563 39.0431...
#> 10 POLYGON ((-121.9564 39.0472...
fb_plot_fields(res$fields, s)
```
