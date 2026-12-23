# Field polygons from field objects

Converts field objects to polygons with their area, perimeter,
compactness and, optionally, mean edge and cropland probability.

## Usage

``` r
fb_polygons(fields, maps = NULL, simplify = 0, min_area = 0)
```

## Arguments

- fields:

  A `SpatRaster` of field objects from
  [`fb_delineate()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_delineate.md).

- maps:

  Optional map `SpatRaster` whose layer means are added per field.

- simplify:

  Simplification tolerance in map units (`0` for none); in geographic
  coordinates a value around half a pixel removes the stair steps of
  pixel edges.

- min_area:

  Minimum polygon area in square metres.

## Value

An `sf` data frame with `field_id`, `area_ha`, `perimeter_m`,
`compactness` (4 pi area / perimeter^2) and map means.

## Examples

``` r
s <- fb_example_stack("california")
m <- fb_model_pretrained("california")
maps <- fb_tbc_maps(s, m)
p <- fb_polygons(fb_delineate(maps, thresholds = m$thresholds), maps)
head(p)
#> Simple feature collection with 6 features and 6 fields
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: -121.9666 ymin: 39.03996 xmax: -121.9613 ymax: 39.05034
#> Geodetic CRS:  WGS 84
#>   field_id   area_ha perimeter_m compactness mean_edge mean_cropland
#> 1        1  3.055309    1274.753  0.23627228 0.2166082     0.7296540
#> 2        2  1.313069    1034.720  0.15411731 0.3804790     0.7004860
#> 3        4  2.429952    1055.754  0.27395673 0.5360228     0.8901568
#> 4        5  7.923355    3191.534  0.09775076 0.3439433     0.8005637
#> 5        6 10.235773    2540.262  0.19933032 0.3947733     0.8380915
#> 6        7  5.939479    1991.288  0.18823057 0.2136070     0.6893353
#>                         geometry
#> 1 POLYGON ((-121.9665 39.0503...
#> 2 POLYGON ((-121.9664 39.0480...
#> 3 POLYGON ((-121.9659 39.0414...
#> 4 POLYGON ((-121.9639 39.0481...
#> 5 POLYGON ((-121.9661 39.0447...
#> 6 POLYGON ((-121.9649 39.0503...
summary(p$area_ha)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>   1.313   2.590   5.939   6.331   9.630  13.625 
```
