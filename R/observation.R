#' Download Observations for a Specific Location
#' 
#' Download observations for a specific query including a location and
#' period.
#' @inheritParams rws_check
#' @inheritDotParams rws_check
#' @param Locatie A location code. A overview of valid codes
#' can be obtained with `rws_get_catalogue()$LocatieLijst`
#' @param raw A `logical` value. If `TRUE` it will return a nested named
#' `list`, just as returned by the API. If `FALSE` (default) the requested data
#' is coerced to a `data.frame`, making it easier to use.
#' @returns Returns a named `list` in case of `raw=TRUE`, or a `data.frame`
#' otherwise.
#' @examples
#' if (interactive()) {
#'   rws_get_observation(
#'     AquoMetadataLijst = c(
#'       Grootheid    = "WATHTE",
#'       Hoedanigheid = "NAP",
#'       Compartiment = "OW",
#'       ProcesType = "meting"
#'     ),
#'     Locatie        = "denhelder.marsdiep",
#'     Periode        = c("2022-12-27", "2023-01-27")
#'   )
#' }
#' @include check.R
#' @export
rws_get_observation <- function(
    AquoMetadataLijst,
    Locatie,
    Periode,
    raw = FALSE,
    ...) {
  payload <- .prep_body(
    AquoMetadataLijst,
    Locatie,
    Periode,
    plus = TRUE
  )
  
  result <-
    .api_pipeline("/ONLINEWAARNEMINGENSERVICES/OphalenWaarnemingen",
                  payload)
  if (raw) return(result)
  result$WaarnemingenLijst[[1]]$MetingenLijst |>
    lapply(as.data.frame) |>
    dplyr::bind_rows() |>
    dplyr::mutate(Tijdstip = lubridate::as_datetime(.data$Tijdstip,
                                                    tz = "CET"))
}