#' Check Availability of Data in the RWS WADAR Database
#' 
#' Query specific fields in the database and find out if there are records
#' available, given the specified restraints.
#' @param AquoMetadataLijst A named `vector` of codes to filter results.
#' Allowed names and accompanying values can be listed with
#' `rws_get_catalogue(Grootheden = TRUE)$AquoJoined`.
#' @param LocatieLijst A `vector` of location codes. A list of valid codes
#' can be obtained with `rws_get_catalogue(join = FALSE)$LocatieLijst`
#' @param Periode A vector of two values: a start datetime and end datetime.
#' The vector can consist of any type that can be converted into a datetime
#' object by `lubridate`.
#' @param ... Ignored.
#' @returns A named `list` indicating if records are available from the data
#' base given the specified restrictions.
#' @examples
#' if (interactive()) {
#'   rws_check(
#'     AquoMetadataLijst = c(
#'       Grootheid    = "WATHTE",
#'       Hoedanigheid = "NAP",
#'       Compartiment = "OW"
#'     ),
#'     LocatieLijst   = "denhelder.marsdiep",
#'     Periode        = c("1988-01-27", "2023-01-27")
#'   )
#' }
#' @export
rws_check <- function(
    AquoMetadataLijst,
    LocatieLijst,
    Periode,
    ...) {
  
  payload <- .prep_body(
    AquoMetadataLijst,
    LocatieLijst,
    Periode
  )
  
  .api_pipeline("/ONLINEWAARNEMINGENSERVICES/CheckWaarnemingenAanwezig",
                payload)
}
