# Download Observations for a Specific Location

Download observations for a specific query including a location and
period.

## Usage

``` r
rws_get_observation(AquoMetadataLijst, Locatie, Periode, raw = FALSE, ...)
```

## Arguments

- AquoMetadataLijst:

  A named `vector` of codes to filter results. Allowed names and
  accompanying values can be listed with
  `rws_get_catalogue(Grootheden = TRUE)$AquoJoined`.

- Locatie:

  A location code. A overview of valid codes can be obtained with
  `rws_get_catalogue()$LocatieLijst`

- Periode:

  A vector of two values: a start datetime and end datetime. The vector
  can consist of any type that can be converted into a datetime object
  by `lubridate`.

- raw:

  A `logical` value. If `TRUE` it will return a nested named `list`,
  just as returned by the API. If `FALSE` (default) the requested data
  is coerced to a `data.frame`, making it easier to use.

- ...:

  Arguments passed on to
  [`rws_check`](https://pepijn-devries.github.io/rwswadar/reference/rws_check.md)

  `LocatieLijst`

  :   A `vector` of location codes. A list of valid codes can be
      obtained with `rws_get_catalogue(join = FALSE)$LocatieLijst`

## Value

Returns a named `list` in case of `raw=TRUE`, or a `data.frame`
otherwise.

## Examples

``` r
if (interactive()) {
  rws_get_observation(
    AquoMetadataLijst = c(
      Grootheid    = "WATHTE",
      Hoedanigheid = "NAP",
      Compartiment = "OW",
      ProcesType = "meting"
    ),
    Locatie        = "denhelder.marsdiep",
    Periode        = c("2022-12-27", "2023-01-27")
  )
}
```
