# Get WADAR API Catalogue Information

Need to know which fields you can query, when requesting data? Consult
the catologue with this function to find out.

## Usage

``` r
rws_get_catalogue(
  BemonsteringsApparaten = FALSE,
  BemonsteringsMethoden = FALSE,
  BemonsteringsSoorten = FALSE,
  BioTaxon = FALSE,
  BioTaxonType = FALSE,
  Compartimenten = FALSE,
  Eenheden = FALSE,
  Grootheden = FALSE,
  Hoedanigheden = FALSE,
  MeetApparaten = FALSE,
  Organen = FALSE,
  Parameters = FALSE,
  Typeringen = FALSE,
  Groeperingen = FALSE,
  WaardeBepalingsmethoden = FALSE,
  WaardeBepalingstechnieken = FALSE,
  WaardeBewerkingsmethoden = FALSE,
  ProcesTypes = FALSE,
  simplify = TRUE,
  join = simplify,
  ...
)
```

## Arguments

- BemonsteringsApparaten, BemonsteringsMethoden, BemonsteringsSoorten,
  BioTaxon, BioTaxonType, Compartimenten, Eenheden, Grootheden,
  Hoedanigheden, MeetApparaten, Organen, Parameters, Typeringen,
  Groeperingen, WaardeBepalingsmethoden, WaardeBepalingstechnieken,
  WaardeBewerkingsmethoden, ProcesTypes:

  Fields for which to obtain valid Codes for querying. If `TRUE` it will
  be included in the response. If not, it will be ignored.

- simplify:

  A `logical` value. If set to `FALSE` the results will be returned as a
  nested named `list`. When set to `TRUE`, the information will be
  structured into `data.frame`s where possible.

- join:

  A `logical` value. If `TRUE` it will join 'Location' and 'Metadata'
  into a single table. This argument is ignored if `simplify=FALSE`.

- ...:

  Ignored.

## Value

Returns a `list`. If `simplify=TRUE` it will contain `data.frame`s.

## Examples

``` r
if (interactive()) {
  rws_get_catalogue(Grootheden = TRUE, Eenheden = TRUE)
}
```
