# rwswadar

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

Use
[`rws_get_docs()`](https://pepijn-devries.github.io/rwswadar/reference/rws_get_docs.md)
and `rws_get_catologue()`, to explore available data and structures. Use
[`rws_get_observation()`](https://pepijn-devries.github.io/rwswadar/reference/rws_get_observation.md)
to download data as shown in the example below.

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

![](reference/figures/README-example-1.png)
