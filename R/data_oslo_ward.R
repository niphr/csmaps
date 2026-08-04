## data.table ----

#' Map of Oslo wards (bydeler) in data.table format
#'
#' We conveniently package map datasets for Oslo wards (bydeler)
#' (taken from Oslo municipality) that can be used in ggplot2 without needing any geo
#' libraries. This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders provided for 2024, 2020. Both hold the 15 wards
#' \code{wardoslo_nor030101} to \code{wardoslo_nor030115}, one closed polygon
#' ring each. The 2024 and 2020 objects are identical, for the maps and for the
#' label datasets alike. Only the default layout is provided; there is no
#' insert-Oslo or split ward map.
#'
#' Each border year has a polygon table (\code{oslo_ward_map_*}) and a label
#' table (\code{oslo_ward_position_geolabels_*}). The two hold the same set of
#' \code{location_code} values, but different columns.
#'
#' @format
#' \code{oslo_ward_map_b2024_default_dt} and
#' \code{oslo_ward_map_b2020_default_dt} are \code{data.table}s with one row per
#' polygon vertex:
#' \describe{
#' \item{long}{Longitude in decimal degrees (WGS84).}
#' \item{lat}{Latitude in decimal degrees (WGS84).}
#' \item{order}{Integer draw order carried over from the source polygon
#'   conversion. \code{ggplot2::geom_polygon()} follows row order, so you rarely
#'   need this column.}
#' \item{group}{Factor, one level per closed polygon ring; use as the
#'   \code{group} aesthetic in ggplot2. Here each ward has exactly one ring.}
#' \item{location_code}{Ward code (e.g. \code{"wardoslo_nor030101"}).}
#' }
#' \code{oslo_ward_position_geolabels_b2024_default_dt} and
#' \code{oslo_ward_position_geolabels_b2020_default_dt} are \code{data.table}s
#' with one row per ward. They carry no \code{repel} column, unlike the county
#' label datasets:
#' \describe{
#' \item{location_code}{Ward code (e.g. \code{"wardoslo_nor030101"}).}
#' \item{long}{Longitude in decimal degrees (WGS84) of the label anchor.}
#' \item{lat}{Latitude in decimal degrees (WGS84) of the label anchor.}
#' }
#' @source Oslo kommune. License: CC BY 4.0.
#' @seealso
#' \code{vignette("layout", package = "csmaps")} draws
#' \code{oslo_ward_map_b2024_default_dt}, and
#' \code{vignette("customization", package = "csmaps")} labels it with
#' \code{oslo_ward_position_geolabels_b2024_default_dt}. No vignette uses the
#' 2020 datasets.
#' @family Oslo ward maps
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::oslo_ward_map_b2024_default_dt,
#'   mapping = aes(group = group, fill = location_code),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + geom_label(
#'   data = csmaps::oslo_ward_position_geolabels_b2024_default_dt,
#'   mapping = aes(label = location_code),
#'   color = "red"
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::oslo_ward_map_b2020_default_dt,
#'   mapping = aes(group = group, fill = location_code),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + geom_label(
#'   data = csmaps::oslo_ward_position_geolabels_b2020_default_dt,
#'   mapping = aes(label = location_code),
#'   color = "red"
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name oslo_ward_map_bxxxx_default_dt
"oslo_ward_map_b2024_default_dt"

#' @name oslo_ward_map_bxxxx_default_dt
"oslo_ward_map_b2020_default_dt"

#' @rdname oslo_ward_map_bxxxx_default_dt
"oslo_ward_position_geolabels_b2024_default_dt"

#' @rdname oslo_ward_map_bxxxx_default_dt
"oslo_ward_position_geolabels_b2020_default_dt"

## sf format ----

#' Map of Oslo wards (bydeler) in sf format
#'
#' We conveniently package map datasets for Oslo wards (bydeler)
#' (taken from Oslo municipality) as simple features objects, suitable for use
#' with the \pkg{sf} package and \code{ggplot2::geom_sf()}.
#' This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders provided for 2024, 2020, in the default layout only. Both hold the
#' 15 wards \code{wardoslo_nor030101} to \code{wardoslo_nor030115}, and the two
#' objects are identical.
#'
#' @format
#' Each dataset is an \code{sf} data frame with one row per ward:
#' \describe{
#' \item{geometry}{MULTIPOLYGON geometry column. Geographic coordinates on
#'   WGS84 (\code{"+proj=longlat +datum=WGS84 +no_defs"}), which \pkg{sf}
#'   treats as equal to EPSG:4326. The objects carry no EPSG authority code,
#'   so \code{sf::st_crs(x)$epsg} is \code{NA}.}
#' \item{location_code}{Ward code (e.g. \code{"wardoslo_nor030101"}).}
#' }
#' @source Oslo kommune. License: CC BY 4.0.
#' @seealso
#' \code{vignette("sf_interactive", package = "csmaps")} shows the sf-plus-
#' \pkg{leaflet} workflow, but on the county sf dataset. No vignette uses an
#' Oslo ward sf dataset.
#' @family Oslo ward maps
#' @family sf maps
#' @examples
#' library(ggplot2)
#' q <- ggplot(csmaps::oslo_ward_map_b2024_default_sf)
#' q <- q + geom_sf(fill = "white", color = "black", linewidth = 0.4)
#' q <- q + theme_void()
#' q
#' @name oslo_ward_map_bxxxx_default_sf
"oslo_ward_map_b2020_default_sf"

#' @name oslo_ward_map_bxxxx_default_sf
"oslo_ward_map_b2024_default_sf"
