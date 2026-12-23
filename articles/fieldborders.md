# Get started with fieldborders

A field border is often hard to see in one satellite image: two fields
of the same crop can look alike on any given day. Over a season the
border becomes obvious, because neighbouring fields are sown, irrigated,
cut and harvested at different times. The **temporal boundary contrast**
(TBC) method in `fieldborders` uses this. For pairs of pixels on either
side of a known border and pairs inside one field, it measures how
differently every band and normalised difference changes between the two
pixels over a season of monthly Sentinel-2 images, ranks the features by
how well this contrast separates the two kinds of pairs, and learns from
the best of them:

- an **edge map**, the probability that a pixel lies on a border between
  two fields, and
- a **cropland map**, the probability that a pixel belongs to a field at
  all.

Field objects are then grown from seeds inside fields by a
marker-controlled watershed on the edge map. The maps can be fused with
the output of a deep segmentation model, and the result is scored with
the object metric of the Fields of The World (FTW) benchmark.

``` r

library(fieldborders)
library(ggplot2)
```

## A Sentinel-2 time series

The package installs a window of about 1 km in Colusa County, California
(rice, orchards and row crops), with the Sentinel-2 scenes of six months
of 2024, ten bands each, on the FTW grid of about 5 m. Three more
windows, and the full monthly series of this one, are downloaded on
first use (see
[`?fb_example_files`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_example_files.md)).

``` r

s <- fb_example_stack("california")
s
#> <fb_stack> 192 x 192 pixels, 6 dates, 10 bands
#>   dates : 2024-01-29 to 2024-11-29 
#>   bands : B02, B03, B04, B05, B06, B07, B08, B8A, B11, B12 
#>   scale : 10000 
#>   crs   : WGS 84 
#>   clear : 100% 100% 100% 100% 100% 100%
```

``` r

fb_plot_rgb(s, date = "2024-07-27")
```

![](fieldborders_files/figure-html/unnamed-chunk-3-1.png)

Your own images enter the same way through
[`fb_read_stack()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_read_stack.md)
(one multi-band file per date) or
[`fb_stack()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_stack.md)
(a `SpatRaster`), and
[`fb_s2_monthly()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_s2_monthly.md)
downloads a monthly series for any area from a STAC catalogue.

## Edge and cropland maps

[`fb_model_pretrained()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_model_pretrained.md)
returns models fitted on reference fields in California and Washington.
[`fb_tbc_maps()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_tbc_maps.md)
applies a model to a stack:

``` r

m <- fb_model_pretrained("general")
m
#> <fb_model> temporal boundary contrast
#>   bands            : B02, B03, B04, B05, B06, B07, B08, B8A, B11, B12 
#>   edge features    : ND(B03,B08) | ND(B02,B07) | B04 | ND(B04,B11) | ND(B03,B11) | ND(B08,B11) | B08 | ND(B02,B05) 
#>   cropland learner : xgboost 
#>   training         : 75 tiles, 467,670 pairs (167,670 across), 1,470,140 pixels
#>   in-sample AUC    : edge 0.902, cropland 0.968
#>   thresholds       : t_edge 0.60, t_field 0.30, min_size 400 pixels
maps <- fb_tbc_maps(s, m)
```

``` r

fb_plot_maps(maps)
```

![](fieldborders_files/figure-html/unnamed-chunk-5-1.png)

## From maps to fields

[`fb_delineate()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_delineate.md)
turns the maps into field objects, with the thresholds that were tuned
for the model on separate reference tiles, and
[`fb_polygons()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_polygons.md)
converts the objects to an `sf` data frame with the area, perimeter,
compactness and mean map values of each field:

``` r

fields <- fb_delineate(maps, thresholds = m$thresholds)
p <- fb_polygons(fields, maps)
head(p)
#> Simple feature collection with 6 features and 6 fields
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: -121.9666 ymin: 39.03996 xmax: -121.9599 ymax: 39.05034
#> Geodetic CRS:  WGS 84
#>   field_id   area_ha perimeter_m compactness mean_edge mean_cropland
#> 1        1 10.753944   4727.5110  0.06046618 0.2443226     0.7525197
#> 2        2  1.616095    881.2579  0.26149935 0.3821666     0.7153128
#> 3        6  2.255983    831.4389  0.41009557 0.4852317     0.8524874
#> 4        7  7.617536   1857.9424  0.27730640 0.2982415     0.7566224
#> 5        8  8.978757   2577.4940  0.16983638 0.3593764     0.8083013
#> 6        9  2.637589    716.7135  0.64524666 0.3453978     0.8982723
#>                         geometry
#> 1 POLYGON ((-121.9666 39.0503...
#> 2 POLYGON ((-121.9666 39.0478...
#> 3 POLYGON ((-121.966 39.0412,...
#> 4 POLYGON ((-121.9638 39.0481...
#> 5 POLYGON ((-121.9636 39.0446...
#> 6 POLYGON ((-121.961 39.04142...
```

[`fb_fields()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_fields.md)
runs these steps in one call.

## Accuracy against reference fields

The window comes with reference fields from the California Department of
Water Resources Statewide Crop Mapping 2024.
[`fb_reference()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_reference.md)
rasterises them to the image grid (field interior, boundary,
background), and
[`fb_evaluate()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_evaluate.md)
matches delineated and reference fields one to one at an intersection
over union above 0.5, as in the FTW benchmark:

``` r

ref_poly <- sf::st_read(fb_example_files("california")$fields, quiet = TRUE)
ref <- fb_reference(ref_poly, s)
ev <- fb_evaluate(ref, fields)
fb_accuracy(ev)[, c("reference_fields", "predicted_fields", "obj_precision", "obj_recall", "obj_f1")]
#>   reference_fields predicted_fields obj_precision obj_recall    obj_f1
#> 1               11               10           0.9  0.8181818 0.8571429
```

``` r

fb_plot_fields(fields, s, date = "2024-07-27", reference = ref_poly)
```

![](fieldborders_files/figure-html/unnamed-chunk-8-1.png)

The dashed white lines are the reference fields. A window this small
holds only ten reference fields, so these numbers say little about
accuracy in general.

## Adding a deep model

Deep segmentation models such as the FTW PRUE models predict, for every
pixel, the probability of background, field interior and field boundary
from two images of the season.
[`fb_prue_predict()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_predict.md)
runs PRUE in R with the `torch` package; the example includes its output
for the window.
[`fb_fuse()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_fuse.md)
combines the deep-model and TBC probabilities with two logistic
regressions fitted on reference pixels:

``` r

dl <- fb_read_probabilities(fb_example_files("california")$prue)
fu <- fb_model_pretrained("general", "fusion")
fused <- fb_fuse(maps, dl, fu)
counts <- rbind(
  cbind(method = "PRUE B3", fb_evaluate(ref, fb_delineate(dl, thresholds = fu$thresholds))),
  cbind(method = "TBC", ev),
  cbind(method = "TBC + PRUE B3", fb_evaluate(ref, fb_delineate(fused, thresholds = fu$thresholds))))
fb_accuracy(counts, by = "method")[, c("method", "obj_precision", "obj_recall", "obj_f1")]
#>          method obj_precision obj_recall    obj_f1
#> 1       PRUE B3         0.875  0.6363636 0.7368421
#> 2           TBC         0.900  0.8181818 0.8571429
#> 3 TBC + PRUE B3         1.000  0.9090909 0.9523810
```

## Training on your own fields

With reference polygons of the area,
[`fb_train()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_train.md)
ranks the candidate features by their contrast across field borders,
selects weakly correlated top features and fits the edge and cropland
models;
[`fb_tune()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_tune.md)
chooses the thresholds on separate tiles. A small model on the example
window:

``` r

m_local <- fb_train(s, ref, n_pairs = 1000, n_pixels = 3000)
m_local
#> <fb_model> temporal boundary contrast
#>   bands            : B02, B03, B04, B05, B06, B07, B08, B8A, B11, B12 
#>   edge features    : B08 | ND(B05,B08) | ND(B07,B08) | ND(B03,B08) | ND(B04,B08) | ND(B02,B08) | B04 | B8A 
#>   cropland learner : xgboost 
#>   training         : 1 tiles, 1,034 pairs (34 across), 6,000 pixels
#>   in-sample AUC    : edge 0.997, cropland 1.000
#>   thresholds       : t_edge 0.50, t_field 0.50, min_size 50 pixels
```

## Where next

The articles on the [documentation
site](https://ehsanrahimi666.github.io/fieldborders/) show how to train
and tune a model on many tiles, how to map a new area from Sentinel-2
with the deep model, the pretrained model in six farming regions, and
the accuracy measures.
