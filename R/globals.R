## documentation:
## https://ddapi20-waterwebservices.rijkswaterstaat.nl/swagger-ui/index.html
.base_url <- "https://ddapi20-waterwebservices.rijkswaterstaat.nl"

.to_nested_tibble <- function(x) {
  x <- lapply(x, function(el) {
    if (is.list(el)) .to_nested_tibble(el) else el
  })
  x <- tryCatch({
    dplyr::bind_rows(x)
  }, error = \(e) unlist(x))
  
  dplyr::tibble(data = list(x))
}

.simplify <- function(x) {
  lapply(x, \(y) {
    .to_nested_tibble(y) |>
      tidyr::unnest("data") |>
      tidyr::unnest("data")
  })
}

.api_pipeline <- function(endpoint, body) {
  .base_url |>
    paste0(endpoint) |>
    httr2::request() |>
    httr2::req_method("POST") |>
    httr2::req_body_json(body) |>
    httr2::req_perform() |>
    httr2::resp_body_json()
}

.prep_period <- function(Periode) {
  Periode <- lubridate::as_datetime(Periode, tz = "CET") |>
    lubridate::format_ISO8601(usetz = TRUE)
  Periode <- sub("([+-]\\d{2})(\\d{2})$", "\\1:\\2", Periode)
}

.prep_body <- function(
    AquoMetadataLijst,
    LocatieLijst,
    Periode,
    plus = FALSE) {
  Periode <- .prep_period(Periode)
  
  AquoMetadataLijst <- lapply(AquoMetadataLijst, \(x) list(Code = x))
  if ("ProcesType" %in% names(AquoMetadataLijst)) {
    AquoMetadataLijst[["ProcesType"]] <- unlist(unname(
      AquoMetadataLijst[["ProcesType"]]
    ))
  }
  result <-
    list(AquoMetadataLijst = list(AquoMetadataLijst),
         LocatieLijst      = list(list(Code = LocatieLijst)),
         Periode           = list(
           Begindatumtijd  = Periode[[1]],
           Einddatumtijd   = Periode[[2]]
         ))
  
  if (plus) {
    names(result)[1] <- "AquoPlusWaarnemingMetadata"
    names(result)[2] <- "Locatie"
    result$AquoPlusWaarnemingMetadata <-
      list(aquoMetadata = result$AquoPlusWaarnemingMetadata[[1]])
    result$Locatie <- result$Locatie[[1]]
  }
  result
}