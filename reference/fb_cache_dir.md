# Cache directory of the package

The PRUE model file
([`fb_prue_download()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_prue_download.md))
and the example windows that are not installed with the package
([`fb_example_files()`](https://ehsanrahimi666.github.io/fieldborders/reference/fb_example_files.md))
are downloaded on first use into the user cache directory of the
package, `tools::R_user_dir("fieldborders", "cache")`. `fb_cache_dir()`
returns this directory and `fb_cache_clear()` deletes it with its
content.

## Usage

``` r
fb_cache_dir()

fb_cache_clear(ask = interactive())
```

## Arguments

- ask:

  Ask for confirmation before deleting (the default in interactive
  sessions).

## Value

`fb_cache_dir()`: the path of the directory. `fb_cache_clear()`:
invisibly, `TRUE` if the directory was deleted.

## Examples

``` r
fb_cache_dir()
#> [1] "/home/runner/.cache/R/fieldborders"
```
