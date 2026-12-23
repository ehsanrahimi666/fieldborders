# Candidate spectral features

Defines the per-date features whose temporal contrast across field
borders is ranked by
[`fb_rank_contrast()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_rank_contrast.md):
the bands and the normalised differences of all band pairs,
`(a - b) / (a + b + 1e-4)`. Further features can be added as rows with
an R expression in the band names.

## Usage

``` r
fb_feature_set(bands)
```

## Arguments

- bands:

  Band names of the stack (Sentinel-2 names such as `"B04"`).

## Value

A data frame with columns `name`, `expr` (an R expression in the band
names) and `type` (`"band"` or `"nd"`).

## Examples

``` r
fs <- fb_feature_set(c("B02", "B03", "B04", "B08"))
fs
#>           name                             expr type
#> 1          B02                              B02 band
#> 2          B03                              B03 band
#> 3          B04                              B04 band
#> 4          B08                              B08 band
#> 5  ND(B02,B03) (B02 - B03) / (B02 + B03 + 1e-4)   nd
#> 6  ND(B02,B04) (B02 - B04) / (B02 + B04 + 1e-4)   nd
#> 7  ND(B02,B08) (B02 - B08) / (B02 + B08 + 1e-4)   nd
#> 8  ND(B03,B04) (B03 - B04) / (B03 + B04 + 1e-4)   nd
#> 9  ND(B03,B08) (B03 - B08) / (B03 + B08 + 1e-4)   nd
#> 10 ND(B04,B08) (B04 - B08) / (B04 + B08 + 1e-4)   nd
# an additional index, the enhanced vegetation index, as an expression in band names
evi <- data.frame(name = "EVI", type = "index",
                  expr = "2.5 * (B08 - B04) / (B08 + 6 * B04 - 7.5 * B02 + 1)")
rbind(fs, evi)
#>           name                                                expr  type
#> 1          B02                                                 B02  band
#> 2          B03                                                 B03  band
#> 3          B04                                                 B04  band
#> 4          B08                                                 B08  band
#> 5  ND(B02,B03)                    (B02 - B03) / (B02 + B03 + 1e-4)    nd
#> 6  ND(B02,B04)                    (B02 - B04) / (B02 + B04 + 1e-4)    nd
#> 7  ND(B02,B08)                    (B02 - B08) / (B02 + B08 + 1e-4)    nd
#> 8  ND(B03,B04)                    (B03 - B04) / (B03 + B04 + 1e-4)    nd
#> 9  ND(B03,B08)                    (B03 - B08) / (B03 + B08 + 1e-4)    nd
#> 10 ND(B04,B08)                    (B04 - B08) / (B04 + B08 + 1e-4)    nd
#> 11         EVI 2.5 * (B08 - B04) / (B08 + 6 * B04 - 7.5 * B02 + 1) index
```
