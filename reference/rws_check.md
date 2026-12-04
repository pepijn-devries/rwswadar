# Check Availability of Data in the RWS WADAR Database

Query specific fields in the database and find out if there are records
available, given the specified restraints.

## Usage

``` r
rws_check(AquoMetadataLijst, LocatieLijst, Periode, ...)
```

## Arguments

- AquoMetadataLijst:

  A named `vector` of codes to filter results. Allowed names and
  accompanying values can be listed with
  `rws_get_catalogue(Grootheden = TRUE)$AquoJoined`.

- LocatieLijst:

  A `vector` of location codes. A list of valid codes can be obtained
  with `rws_get_catalogue(join = FALSE)$LocatieLijst`

- Periode:

  A vector of two values: a start datetime and end datetime. The vector
  can consist of any type that can be converted into a datetime object
  by `lubridate`.

- ...:

  Ignored.

## Value

A named `list` indicating if records are available from the data base
given the specified restrictions.

## Examples

``` r
if (interactive()) {
  rws_check(
    AquoMetadataLijst = c(
      Grootheid    = "WATHTE",
      Hoedanigheid = "NAP",
      Compartiment = "OW"
    ),
    LocatieLijst   = "denhelder.marsdiep",
    Periode        = c("1988-01-27", "2023-01-27")
  )
}
```
