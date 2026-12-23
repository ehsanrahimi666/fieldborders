# Example data

Sentinel-2 time series of four agricultural landscapes (for each month,
the scene with the fewest invalid pixels in the tile that holds the
window; ten bands, resampled to the Fields of The World grid of about 5
m), with the output of the PRUE deep model for the same window
([`fb_prue_predict()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_predict.md)
on the example stack), the Fields of The World global field map of the
same year where available, and reference field polygons where their
licence allows redistribution:

## Usage

``` r
fb_example_files(name = fb_example_names(), full = FALSE)

fb_example_stack(name = fb_example_names(), full = FALSE)

fb_example_bands()

fb_example_names()
```

## Arguments

- name:

  Example name, one of `fb_example_names()`.

- full:

  Use the full monthly series of the California example instead of the
  installed one; the other examples always have their full series.

## Value

`fb_example_files()`: a list with the image and clear-mask files, the
dates, and the paths of the reference fields (`fields`), PRUE
probabilities (`prue`) and FTW map (`ftw`); missing items are `NULL`.
`fb_example_stack()`: an `fb_stack`. `fb_example_bands()`: the band
names of the example images. `fb_example_names()`: the example names.

## Details

- `"california"`: Colusa County, Sacramento Valley, USA, 2024: rice,
  orchards and row crops. Reference fields from the California
  Department of Water Resources Statewide Crop Mapping 2024 (CC0-1.0).
  PRUE months March and July.

- `"washington"`: Columbia Basin, Washington, USA, 2024: centre-pivot
  and rectangular irrigated fields. PRUE months March and July.

- `"brazil"`: Tocantins, Brazil, season July 2019 to June 2020: large
  summer-crop fields in the Cerrado. PRUE months September and January.

- `"moghan"`: Moghan plain, Ardabil, Iran, 2024: narrow strip fields.
  PRUE months March and July.

The windows are 192 x 192 pixels (about 1 km across; 160 x 160 pixels
for `"moghan"`) and lie in tiles that were not used to fit or tune the
pretrained models. The California example is installed with the package
with the scenes of the odd months (January to November). The full
monthly series of all four examples are kept in the Zenodo record of the
package data
([doi:10.5281/zenodo.25435049](https://doi.org/10.5281/zenodo.25435049)
); the windows of `"washington"`, `"brazil"` and `"moghan"`, and the
full California series (`full = TRUE`), are downloaded into the cache
directory
([`fb_cache_dir()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_cache_dir.md))
on first use.

Contains modified Copernicus Sentinel data 2019, 2020 and 2024. The FTW
global field map is licensed CC-BY-4.0 (Fields of The World).

## Examples

``` r
fb_example_names()
#> [1] "california" "washington" "brazil"     "moghan"    
s <- fb_example_stack("california")
s
#> <fb_stack> 192 x 192 pixels, 6 dates, 10 bands
#>   dates : 2024-01-29 to 2024-11-29 
#>   bands : B02, B03, B04, B05, B06, B07, B08, B8A, B11, B12 
#>   scale : 10000 
#>   crs   : WGS 84 
#>   clear : 100% 100% 100% 100% 100% 100% 
fb_plot_rgb(s, date = "2024-07-27")

str(fb_example_files("california"))
#> List of 6
#>  $ images: chr [1:6] "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-01-29.tif" "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-03-19.tif" "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-05-28.tif" "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-07-27.tif" ...
#>  $ clear : chr [1:6] "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-01-29_clear.tif" "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-03-19_clear.tif" "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-05-28_clear.tif" "/home/runner/work/_temp/Library/fieldborders/extdata/california/s2_2024-07-27_clear.tif" ...
#>  $ dates : Date[1:6], format: "2024-01-29" "2024-03-19" ...
#>  $ fields: chr "/home/runner/work/_temp/Library/fieldborders/extdata/california/fields.gpkg"
#>  $ prue  : chr "/home/runner/work/_temp/Library/fieldborders/extdata/california/prue_b3.tif"
#>  $ ftw   : chr "/home/runner/work/_temp/Library/fieldborders/extdata/california/ftw_global.gpkg"
if (FALSE) { # \dontrun{
# downloads the Washington window (about 5 MB) on first use
w <- fb_example_stack("washington")
fb_plot_rgb(w, date = 7)
} # }
```
