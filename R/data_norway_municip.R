# ***************************** #
# map default ----

## data.table ----
#' Maps of Norwegian municipalities in data.table format
#'
#' We conveniently package map datasets for Norwegian municipalities
#' (taken from Geonorge) that can be used in ggplot2 without needing any geo
#' libraries. This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024, 2020, and 2019 are provided, holding 356, 356 and 422
#' municipalities respectively.
#'
#' The 2024 datasets are one municipality short of the official 2024 set of 357.
#' Haram (\code{municip_nor1580}) was separated from \code{municip_nor1508} on
#' 1 January 2024, but it has no polygon here: the \code{municip_nor1508}
#' coordinates are unchanged from \code{municip_nor1507} in the 2020 datasets,
#' so the Haram area is still inside \code{municip_nor1508}.
#'
#' Each border year has a polygon table (\code{nor_municip_map_*}) and a label
#' table (\code{nor_municip_position_geolabels_*}). The two hold the same set of
#' \code{location_code} values, but different columns.
#'
#' @format
#' The three \code{nor_municip_map_*_default_dt} datasets are \code{data.table}s
#' with one row per polygon vertex:
#' \describe{
#' \item{long}{Longitude in decimal degrees (WGS84).}
#' \item{lat}{Latitude in decimal degrees (WGS84).}
#' \item{order}{Integer draw order carried over from the source polygon
#'   conversion. \code{ggplot2::geom_polygon()} follows row order, so you rarely
#'   need this column, and its values are not contiguous in every dataset.}
#' \item{group}{Factor, one level per closed polygon ring; use as the
#'   \code{group} aesthetic in ggplot2. Several rings can share one
#'   \code{location_code}.}
#' \item{location_code}{Municipality code (e.g. \code{"municip_nor0301"}).}
#' }
#' The three \code{nor_municip_position_geolabels_*_default_dt} datasets are
#' \code{data.table}s with one row per municipality. They carry no \code{repel}
#' column, unlike the county label datasets:
#' \describe{
#' \item{location_code}{Municipality code (e.g. \code{"municip_nor0301"}).}
#' \item{long}{Longitude in decimal degrees (WGS84) of the label anchor.}
#' \item{lat}{Latitude in decimal degrees (WGS84) of the label anchor.}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("csmaps", package = "csmaps")} draws
#' \code{nor_municip_map_b2024_default_dt}. No vignette uses the 2020 or 2019
#' datasets, or any label dataset on this page.
#' @family municipality maps
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2024_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2020_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2019 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2019_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name nor_municip_map_bxxxx_default_dt
"nor_municip_map_b2024_default_dt"

#' @name nor_municip_map_bxxxx_default_dt
"nor_municip_map_b2020_default_dt"

#' @rdname nor_municip_map_bxxxx_default_dt
"nor_municip_map_b2019_default_dt"

#' @rdname nor_municip_map_bxxxx_default_dt
"nor_municip_position_geolabels_b2024_default_dt"

#' @rdname nor_municip_map_bxxxx_default_dt
"nor_municip_position_geolabels_b2020_default_dt"

#' @rdname nor_municip_map_bxxxx_default_dt
"nor_municip_position_geolabels_b2019_default_dt"

## sf format ----
#' Maps of Norwegian municipalities in sf format
#'
#' We conveniently package map datasets for Norwegian municipalities
#' (taken from Geonorge) as simple features objects, suitable for use with the
#' \pkg{sf} package and \code{ggplot2::geom_sf()}.
#' This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024, 2020, and 2019 are provided, in the default layout only,
#' holding 356, 356 and 422 municipalities respectively. The 2024 datasets carry
#' the same Haram gap as the data.table versions; see
#' \code{\link{nor_municip_map_bxxxx_default_dt}}.
#'
#' @format
#' Each dataset is an \code{sf} data frame with one row per municipality:
#' \describe{
#' \item{geometry}{MULTIPOLYGON geometry column. Geographic coordinates on
#'   WGS84 (\code{"+proj=longlat +datum=WGS84 +no_defs"}), which \pkg{sf}
#'   treats as equal to EPSG:4326. The objects carry no EPSG authority code,
#'   so \code{sf::st_crs(x)$epsg} is \code{NA}.}
#' \item{location_code}{Municipality code (e.g. \code{"municip_nor0301"}).}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("sf_interactive", package = "csmaps")} shows the sf-plus-
#' \pkg{leaflet} workflow, but on the county sf dataset. No vignette uses a
#' municipality sf dataset.
#' @family municipality maps
#' @family sf maps
#' @examples
#' library(ggplot2)
#' q <- ggplot(csmaps::nor_municip_map_b2024_default_sf)
#' q <- q + geom_sf(fill = "white", color = "black", linewidth = 0.2)
#' q <- q + theme_void()
#' q
#' @name nor_municip_map_bxxxx_default_sf
"nor_municip_map_b2024_default_sf"

#' @name nor_municip_map_bxxxx_default_sf
"nor_municip_map_b2020_default_sf"

#' @rdname nor_municip_map_bxxxx_default_sf
"nor_municip_map_b2019_default_sf"

# ***************************** #
# map insert oslo ----

#' Maps of Norwegian municipalities with an insert for Oslo in data.table format
#'
#' We conveniently package map datasets for Norwegian municipalities
#' (taken from Geonorge) that can be used in ggplot2 without needing any geo
#' libraries. Every municipality keeps its default position, and a magnified
#' copy of the Oslo municipality is added in the blank area east of the mainland
#' outline. This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024, 2020, and 2019 are provided, holding 356, 356 and 422
#' municipalities respectively. The 2024 datasets carry the same Haram gap as
#' the default layout; see \code{\link{nor_municip_map_bxxxx_default_dt}}.
#'
#' Oslo therefore appears twice. Both copies keep
#' \code{location_code == "municip_nor0301"}; the magnified copy takes
#' \code{group} levels that start with \code{"x"} and spans longitude 17.99 to
#' 23.08 and latitude 60.39 to 63.96. It is the municipality outline, not the
#' 15 city wards; for those, see
#' \code{\link{oslo_ward_map_bxxxx_default_dt}}. Pair the dataset with
#' \code{\link{nor_xxx_position_title_insert_oslo_bxxxx_insert_oslo_dt}}, which
#' holds the coordinate for an "Oslo" caption above the magnified copy.
#'
#' Each border year has a polygon table (\code{nor_municip_map_*}) and a label
#' table (\code{nor_municip_position_geolabels_*}). The two hold the same set of
#' \code{location_code} values, but different columns.
#'
#' @format
#' The three \code{nor_municip_map_*_insert_oslo_dt} datasets are
#' \code{data.table}s with one row per polygon vertex:
#' \describe{
#' \item{long}{Longitude in decimal degrees (WGS84).}
#' \item{lat}{Latitude in decimal degrees (WGS84).}
#' \item{order}{Integer draw order carried over from the source polygon
#'   conversion. \code{ggplot2::geom_polygon()} follows row order, so you rarely
#'   need this column, and its values are not contiguous in every dataset.}
#' \item{group}{Factor, one level per closed polygon ring; use as the
#'   \code{group} aesthetic in ggplot2. Several rings can share one
#'   \code{location_code}.}
#' \item{location_code}{Municipality code (e.g. \code{"municip_nor0301"}).}
#' }
#' The three \code{nor_municip_position_geolabels_*_insert_oslo_dt} datasets are
#' \code{data.table}s with one row per municipality. They carry no \code{repel}
#' column, unlike the county label datasets:
#' \describe{
#' \item{location_code}{Municipality code (e.g. \code{"municip_nor0301"}).}
#' \item{long}{Longitude in decimal degrees (WGS84) of the label anchor.}
#' \item{lat}{Latitude in decimal degrees (WGS84) of the label anchor.}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("layout", package = "csmaps")} explains the insert-Oslo
#' layout, but draws it with the county map. No vignette uses a municipality
#' insert-Oslo dataset.
#' @family municipality maps
#' @family insert-Oslo layout datasets
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2024_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + annotate(
#'   "text",
#'   x = csmaps::nor_xxx_position_title_insert_oslo_b2024_insert_oslo_dt$long,
#'   y = csmaps::nor_xxx_position_title_insert_oslo_b2024_insert_oslo_dt$lat,
#'   label = "Oslo"
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2020_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + annotate(
#'   "text",
#'   x = csmaps::nor_xxx_position_title_insert_oslo_b2020_insert_oslo_dt$long,
#'   y = csmaps::nor_xxx_position_title_insert_oslo_b2020_insert_oslo_dt$lat,
#'   label = "Oslo"
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2019 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2019_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + annotate(
#'   "text",
#'   x = csmaps::nor_xxx_position_title_insert_oslo_b2019_insert_oslo_dt$long,
#'   y = csmaps::nor_xxx_position_title_insert_oslo_b2019_insert_oslo_dt$lat,
#'   label = "Oslo"
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name nor_municip_map_bxxxx_insert_oslo_dt
"nor_municip_map_b2024_insert_oslo_dt"

#' @name nor_municip_map_bxxxx_insert_oslo_dt
"nor_municip_map_b2020_insert_oslo_dt"

#' @rdname nor_municip_map_bxxxx_insert_oslo_dt
"nor_municip_map_b2019_insert_oslo_dt"

#' @rdname nor_municip_map_bxxxx_insert_oslo_dt
"nor_municip_position_geolabels_b2024_insert_oslo_dt"

#' @rdname nor_municip_map_bxxxx_insert_oslo_dt
"nor_municip_position_geolabels_b2020_insert_oslo_dt"

#' @rdname nor_municip_map_bxxxx_insert_oslo_dt
"nor_municip_position_geolabels_b2019_insert_oslo_dt"

# ***************************** #
# map split ----

#' Split map of Norwegian municipalities in data.table format
#'
#' We conveniently package map datasets for Norwegian municipalities
#' (taken from Geonorge) that can be used in ggplot2 without needing any geo
#' libraries. The split layout moves the far-northern municipalities down beside
#' southern Norway, which cuts the whitespace that a full-length map leaves.
#' This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024 and 2020 are provided, each holding 356 municipalities. Both
#' layouts move 80 of them. In 2024 those are the municipalities of Nordland
#' (codes \code{municip_nor18xx}), Troms (\code{municip_nor55xx}) and Finnmark
#' (\code{municip_nor56xx}); in 2020 they are Nordland
#' (\code{municip_nor18xx}) and Troms og Finnmark (\code{municip_nor54xx}).
#' Every other municipality keeps its default coordinates. The package holds no
#' Svalbard or Jan Mayen polygons, in this layout or any other.
#'
#' Unlike the county split maps, these datasets hold no magnified copy of Oslo,
#' so \code{annotate_oslo_nor_map_bxxxx_split_dt()} would draw an empty box on
#' them. There is no matching \code{nor_municip_position_geolabels_*_split_dt}
#' label dataset.
#'
#' The 2024 datasets carry the same Haram gap as the default layout; see
#' \code{\link{nor_municip_map_bxxxx_default_dt}}.
#'
#' @format
#' Both datasets are \code{data.table}s with one row per polygon vertex:
#' \describe{
#' \item{long}{Longitude in decimal degrees (WGS84).}
#' \item{lat}{Latitude in decimal degrees (WGS84).}
#' \item{order}{Integer draw order carried over from the source polygon
#'   conversion. \code{ggplot2::geom_polygon()} follows row order, so you rarely
#'   need this column, and its values are not contiguous in every dataset.}
#' \item{group}{Factor, one level per closed polygon ring; use as the
#'   \code{group} aesthetic in ggplot2. Several rings can share one
#'   \code{location_code}.}
#' \item{location_code}{Municipality code (e.g. \code{"municip_nor0301"}).}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("layout", package = "csmaps")} explains the split layout, but
#' draws it with the county map. No vignette uses a municipality split dataset.
#' @family municipality maps
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2024_split_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_municip_map_b2020_split_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.2
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name nor_municip_map_bxxxx_split_dt
"nor_municip_map_b2024_split_dt"

#' @name nor_municip_map_bxxxx_split_dt
"nor_municip_map_b2020_split_dt"
