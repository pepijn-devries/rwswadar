# Visualise RWS WADAR Data Locations

Use the `leaflet` package to visualise locations. When hovering over
locations with the mouse pointer, the location code will be displayed.

## Usage

``` r
rws_show_locations(...)
```

## Arguments

- ...:

  Ignored.

## Examples

``` r
if (interactive() && requireNamespace("leaflet")) {
  rws_show_locations()
}
```
