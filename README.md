
<!-- README.md is generated from README.Rmd. Please edit that file -->

# rwswadar

<!-- badges: start -->

[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![R-CMD-check](https://github.com/pepijn-devries/rwswadar/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/pepijn-devries/rwswadar/actions/workflows/R-CMD-check.yaml)
[![csquares status
badge](https://pepijn-devries.r-universe.dev/badges/rwswadar)](https://pepijn-devries.r-universe.dev/rwswadar)
<!-- badges: end -->

A wrapper for the [‘Swagger Application Programming
Interface’](https://ddapi20-waterwebservices.rijkswaterstaat.nl/swagger-ui/index.html)
that serves data from the WADAR database of Rijkswaterstaat (RWS). More
information at <https://www.rijkswaterstaat.nl/water/waterdata>.

## Installation

You can install the development version of rwswadar from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("pepijn-devries/rwswadar")
```

or from R-Universe with:

``` r
install.packages("rwswadar", repos = c('https://pepijn-devries.r-universe.dev', 'https://cloud.r-project.org'))
```

## Example

Use `rws_get_docs()` and `rws_get_catologue()`, to explore available
data and structures. Use `rws_get_observation()` to download data as
shown in the example below.

``` r
library(rwswadar)

data <-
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

plot(data$Tijdstip, data$Meetwaarde.Waarde_Numeriek, type = "l")
```

<img src="man/figures/README-example-1.png" alt="" width="100%" />
