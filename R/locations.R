#' Visualise RWS WADAR Data Locations
#' 
#' Use the `leaflet` package to visualise locations. When hovering over
#' locations with the mouse pointer, the location code will be displayed.
#' @param ... Ignored.
#' @examples
#' if (interactive() && requireNamespace("leaflet")) {
#'   rws_show_locations()
#' }
#' @include catalogus.R
#' @export
rws_show_locations <- function(...) {
  
  catalog <- rws_get_catalogue(join = FALSE)
  
  if (requireNamespace("leaflet")) {
    
    leaflet::leaflet(data = catalog$LocatieLijst) |>
      leaflet::addTiles() |>
      leaflet::addCircleMarkers(lat = ~Lat, lng = ~Lon, label = ~Code)
    
  } else {
    
    stop(paste("This function requires package 'leaflet'.",
               "Please install and try again."))
    
  }
}