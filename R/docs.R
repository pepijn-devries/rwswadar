#' Get a Named List With API Documentation
#' 
#' Not required for accessing the services. It contains technical
#' specifications and data structures of the RWS WADAR data Swagger API.
#' @param ... Ignored
#' @examples
#' if (interactive()) {
#'   rws_get_docs()
#' }
#' @include globals.R
#' @export
rws_get_docs <- function(...) {
  .base_url |>
    paste0("/webservices-api-docs") |>
    httr2::request() |>
    httr2::req_perform() |>
    httr2::resp_body_json()
}