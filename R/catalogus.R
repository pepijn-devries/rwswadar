#' Get WADAR API Catalogue Information
#' 
#' Need to know which fields you can query, when requesting data? Consult
#' the catologue with this function to find out.
#' @param BemonsteringsApparaten,BemonsteringsMethoden,BemonsteringsSoorten,BioTaxon,BioTaxonType,Compartimenten,Eenheden,Grootheden,Hoedanigheden,MeetApparaten,Organen,Parameters,Typeringen,Groeperingen,WaardeBepalingsmethoden,WaardeBepalingstechnieken,WaardeBewerkingsmethoden,ProcesTypes
#' Fields for which to obtain valid Codes for querying. If `TRUE` it will
#' be included in the response. If not, it will be ignored.
#' @param simplify A `logical` value. If set to `FALSE` the results will be
#' returned as a nested named `list`. When set to `TRUE`, the information will
#' be structured into `data.frame`s where possible.
#' @param join A `logical` value. If `TRUE` it will join 'Location' and
#' 'Metadata' into a single table. This argument is ignored if `simplify=FALSE`.
#' @param ... Ignored.
#' @returns Returns a `list`. If `simplify=TRUE` it will contain `data.frame`s.
#' @examples
#' if (interactive()) {
#'   rws_get_catalogue(Grootheden = TRUE, Eenheden = TRUE)
#' }
#' @include globals.R
#' @export
rws_get_catalogue <- function(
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
    ...) {
  CatalogusFilter <- as.list(environment())
  CatalogusFilter[["simplify"]] <- NULL
  result <- .base_url |>
    paste0("/METADATASERVICES/OphalenCatalogus") |>
    httr2::request() |>
    httr2::req_method("POST") |>
    httr2::req_body_json(
      list(CatalogusFilter = CatalogusFilter)
    ) |>
    httr2::req_perform() |>
    httr2::resp_body_json()
  if (simplify) {
    result <- .simplify(result)
    if (ncol(result$AquoMetadataLijst) > 2L) {
      result$AquoMetadataLijst <-
        result$AquoMetadataLijst |>
        tidyr::pivot_longer(!c("AquoMetadata_MessageID",
                               "Parameter_Wat_Omschrijving"),
                            names_to = "Parameter", values_to = "Waarde") |>
        tidyr::unnest_wider("Waarde") |>
        dplyr::mutate(data = lapply(.data$data, as.data.frame)) |>
        tidyr::unnest_wider("data")
    }
    result <- lapply(result, \(x) {
      if (all("data" %in% names(x))) {
        x[["data"]]
      } else x
    })
    
    if (join) {
      result$AquoJoined <-
        dplyr::left_join(
          result$AquoMetadataLocatieLijst,
          result$LocatieLijst,
          "Locatie_MessageID"
        ) |>
        dplyr::rename(
          Code_Locatie = "Code",
          Naam_Locatie = "Naam",
          Omschrijving_Locatie = "Omschrijving"
        ) |>
        dplyr::left_join(
          result$AquoMetadataLijst,
          c(AquoMetaData_MessageID = "AquoMetadata_MessageID")
        )
      result$AquoMetadataLijst <- NULL
      result$AquoMetadataLocatieLijst <- NULL
      result$LocatieLijst <- NULL
    }
  }
  result
}
