# ***************************** #
# map default ----

## data.table ----
#' Maps of Norwegian counties in data.table format
#'
#' We conveniently package map datasets for Norwegian counties
#' (taken from Geonorge) that can be used in ggplot2 without needing any geo
#' libraries. This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024, 2020, 2019, and 2017 are provided. The number of counties
#' differs by border year: 15 in 2024, 11 in 2020, 18 in 2019, and 19 in 2017.
#'
#' Each border year has a polygon table (\code{nor_county_map_*}) and a label
#' table (\code{nor_county_position_geolabels_*}). The two hold the same set of
#' \code{location_code} values, but different columns.
#'
#' @format
#' The four \code{nor_county_map_*_default_dt} datasets are \code{data.table}s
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
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' }
#' The four \code{nor_county_position_geolabels_*_default_dt} datasets are
#' \code{data.table}s with one row per county:
#' \describe{
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' \item{long}{Longitude in decimal degrees (WGS84) of the label anchor.}
#' \item{lat}{Latitude in decimal degrees (WGS84) of the label anchor.}
#' \item{repel}{Logical layout flag. Draw the \code{TRUE} rows with
#'   \code{ggrepel::geom_label_repel()} and the \code{FALSE} rows with
#'   \code{ggplot2::geom_label()}.}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("csmaps", package = "csmaps")} draws this map, and
#' \code{vignette("layout", package = "csmaps")} explains the naming scheme.
#' Both use \code{nor_county_map_b2024_default_dt}. No vignette uses the 2020,
#' 2019 or 2017 datasets, or any label dataset on this page.
#' @family county maps
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2024_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2020_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2019 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2019_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2017 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2017_default_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name nor_county_map_bxxxx_default_dt
"nor_county_map_b2024_default_dt"

#' @name nor_county_map_bxxxx_default_dt
"nor_county_map_b2020_default_dt"

#' @rdname nor_county_map_bxxxx_default_dt
"nor_county_map_b2019_default_dt"

#' @rdname nor_county_map_bxxxx_default_dt
"nor_county_map_b2017_default_dt"

#' @rdname nor_county_map_bxxxx_default_dt
"nor_county_position_geolabels_b2024_default_dt"

#' @rdname nor_county_map_bxxxx_default_dt
"nor_county_position_geolabels_b2020_default_dt"

#' @rdname nor_county_map_bxxxx_default_dt
"nor_county_position_geolabels_b2019_default_dt"

#' @rdname nor_county_map_bxxxx_default_dt
"nor_county_position_geolabels_b2017_default_dt"

## sf format ----
#' Maps of Norwegian counties in sf format
#'
#' We conveniently package map datasets for Norwegian counties
#' (taken from Geonorge) as simple features objects, suitable for use with the
#' \pkg{sf} package and \code{ggplot2::geom_sf()}.
#' This data is licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024, 2020, 2019, and 2017 are provided, in the default layout
#' only. The number of counties differs by border year: 15 in 2024, 11 in 2020,
#' 18 in 2019, and 19 in 2017.
#'
#' @format
#' Each dataset is an \code{sf} data frame with one row per county:
#' \describe{
#' \item{geometry}{MULTIPOLYGON geometry column. Geographic coordinates on
#'   WGS84 (\code{"+proj=longlat +datum=WGS84 +no_defs"}), which \pkg{sf}
#'   treats as equal to EPSG:4326. The objects carry no EPSG authority code,
#'   so \code{sf::st_crs(x)$epsg} is \code{NA}.}
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("sf_interactive", package = "csmaps")} passes
#' \code{nor_county_map_b2024_default_sf} to \pkg{leaflet}. No vignette uses the
#' 2020, 2019 or 2017 sf datasets.
#' @family county maps
#' @family sf maps
#' @examples
#' library(ggplot2)
#' q <- ggplot(csmaps::nor_county_map_b2024_default_sf)
#' q <- q + geom_sf(fill = "white", color = "black", linewidth = 0.4)
#' q <- q + theme_void()
#' q
#' @name nor_county_map_bxxxx_default_sf
"nor_county_map_b2024_default_sf"

#' @name nor_county_map_bxxxx_default_sf
"nor_county_map_b2020_default_sf"

#' @name nor_county_map_bxxxx_default_sf
"nor_county_map_b2019_default_sf"

#' @name nor_county_map_bxxxx_default_sf
"nor_county_map_b2017_default_sf"

# ***************************** #
# map insert oslo ----

#' Maps of Norwegian counties with an insert for Oslo in data.table format
#'
#' We conveniently package map datasets for Norwegian counties
#' (taken from Geonorge) that can be used in ggplot2 without needing any geo
#' libraries. Every county keeps its default position, and a magnified copy of
#' Oslo is added in the blank area east of the mainland outline. This data is
#' licensed under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024, 2020, 2019, and 2017 are provided. The number of counties
#' differs by border year: 15 in 2024, 11 in 2020, 18 in 2019, and 19 in 2017.
#'
#' Oslo therefore appears twice. Both copies keep
#' \code{location_code == "county_nor03"}; the magnified copy takes \code{group}
#' levels that start with \code{"x"} and spans longitude 17.99 to 23.08 and
#' latitude 60.39 to 63.96. Pair the dataset with
#' \code{\link{nor_xxx_position_title_insert_oslo_bxxxx_insert_oslo_dt}}, which
#' holds the coordinate for an "Oslo" caption above that copy.
#'
#' Each border year has a polygon table (\code{nor_county_map_*}) and a label
#' table (\code{nor_county_position_geolabels_*}). The two hold the same set of
#' \code{location_code} values, but different columns.
#'
#' @format
#' The four \code{nor_county_map_*_insert_oslo_dt} datasets are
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
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' }
#' The four \code{nor_county_position_geolabels_*_insert_oslo_dt} datasets are
#' \code{data.table}s with one row per county:
#' \describe{
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' \item{long}{Longitude in decimal degrees (WGS84) of the label anchor.}
#' \item{lat}{Latitude in decimal degrees (WGS84) of the label anchor.}
#' \item{repel}{Logical layout flag. Draw the \code{TRUE} rows with
#'   \code{ggrepel::geom_label_repel()} and the \code{FALSE} rows with
#'   \code{ggplot2::geom_label()}.}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("layout", package = "csmaps")} draws
#' \code{nor_county_map_b2024_insert_oslo_dt} and explains the layout. No
#' vignette uses the 2020, 2019 or 2017 datasets, or any label dataset on this
#' page.
#' @family county maps
#' @family insert-Oslo layout datasets
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2024_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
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
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2020_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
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
#'   data = csmaps::nor_county_map_b2019_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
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
#'
#' # 2017 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2017_insert_oslo_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + annotate(
#'   "text",
#'   x = csmaps::nor_xxx_position_title_insert_oslo_b2017_insert_oslo_dt$long,
#'   y = csmaps::nor_xxx_position_title_insert_oslo_b2017_insert_oslo_dt$lat,
#'   label = "Oslo"
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name nor_county_map_bxxxx_insert_oslo_dt
"nor_county_map_b2024_insert_oslo_dt"

#' @name nor_county_map_bxxxx_insert_oslo_dt
"nor_county_map_b2020_insert_oslo_dt"

#' @rdname nor_county_map_bxxxx_insert_oslo_dt
"nor_county_map_b2019_insert_oslo_dt"

#' @rdname nor_county_map_bxxxx_insert_oslo_dt
"nor_county_map_b2017_insert_oslo_dt"

#' @rdname nor_county_map_bxxxx_insert_oslo_dt
"nor_county_position_geolabels_b2024_insert_oslo_dt"

#' @rdname nor_county_map_bxxxx_insert_oslo_dt
"nor_county_position_geolabels_b2020_insert_oslo_dt"

#' @rdname nor_county_map_bxxxx_insert_oslo_dt
"nor_county_position_geolabels_b2019_insert_oslo_dt"

#' @rdname nor_county_map_bxxxx_insert_oslo_dt
"nor_county_position_geolabels_b2017_insert_oslo_dt"

# ***************************** #
# map split ----

#' Split map of Norwegian counties in data.table format
#'
#' We conveniently package map datasets for Norwegian counties
#' (taken from Geonorge) that can be used in ggplot2 without needing any geo
#' libraries. The split layout moves the far-northern counties down beside
#' southern Norway, which cuts the whitespace that a full-length map leaves, and
#' it adds a magnified copy of Oslo in the lower left. This data is licensed
#' under Creative Commons BY 4.0 (CC BY 4.0).
#'
#' Borders for 2024 (15 counties) and 2020 (11 counties) are provided. The 2024
#' layout moves Nordland (\code{county_nor18}), Troms (\code{county_nor55}) and
#' Finnmark (\code{county_nor56}). The 2020 layout moves Nordland
#' (\code{county_nor18}) and Troms og Finnmark (\code{county_nor54}). Every
#' other county keeps its default coordinates. The package holds no Svalbard or
#' Jan Mayen polygons, in this layout or any other.
#'
#' Oslo appears twice. Both copies keep
#' \code{location_code == "county_nor03"}; the magnified copy takes \code{group}
#' levels that start with \code{"x"} and spans longitude 0.74 to 3.52 and
#' latitude 59.30 to 61.24. Draw a box and caption around it with
#' \code{annotate_oslo_nor_map_bxxxx_split_dt()}.
#'
#' Each border year has a polygon table (\code{nor_county_map_*}) and a label
#' table (\code{nor_county_position_geolabels_*}). The two hold the same set of
#' \code{location_code} values, but different columns.
#'
#' @format
#' \code{nor_county_map_b2024_split_dt} and \code{nor_county_map_b2020_split_dt}
#' are \code{data.table}s with one row per polygon vertex:
#' \describe{
#' \item{long}{Longitude in decimal degrees (WGS84).}
#' \item{lat}{Latitude in decimal degrees (WGS84).}
#' \item{order}{Integer draw order carried over from the source polygon
#'   conversion. \code{ggplot2::geom_polygon()} follows row order, so you rarely
#'   need this column, and its values are not contiguous in every dataset.}
#' \item{group}{Factor, one level per closed polygon ring; use as the
#'   \code{group} aesthetic in ggplot2. Several rings can share one
#'   \code{location_code}.}
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' }
#' \code{nor_county_position_geolabels_b2024_split_dt} and
#' \code{nor_county_position_geolabels_b2020_split_dt} are \code{data.table}s
#' with one row per county:
#' \describe{
#' \item{location_code}{County code (e.g. \code{"county_nor03"}).}
#' \item{long}{Longitude in decimal degrees (WGS84) of the label anchor.}
#' \item{lat}{Latitude in decimal degrees (WGS84) of the label anchor.}
#' \item{repel}{Logical layout flag. Draw the \code{TRUE} rows with
#'   \code{ggrepel::geom_label_repel()} and the \code{FALSE} rows with
#'   \code{ggplot2::geom_label()}.}
#' }
#' @source Kartverket / Geonorge \url{https://www.geonorge.no/}. License: CC BY 4.0.
#' @seealso
#' \code{vignette("layout", package = "csmaps")} draws
#' \code{nor_county_map_b2024_split_dt}, and
#' \code{vignette("customization", package = "csmaps")} colours it and labels it
#' with \code{nor_county_position_geolabels_b2024_split_dt}. No vignette uses
#' the 2020 datasets.
#' @family county maps
#' @examples
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + csmaps::annotate_oslo_nor_map_bxxxx_split_dt()
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2024_split_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2024 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + csmaps::annotate_oslo_nor_map_bxxxx_split_dt()
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2024_split_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + ggrepel::geom_label_repel(
#'   data = csmaps::nor_county_position_geolabels_b2024_split_dt[repel==TRUE],
#'   mapping = aes(x = long, y = lat, label = location_code),
#'   size = 3,
#'   label.size = 0.1,
#'   label.r = grid::unit(0, "lines"),
#'   min.segment.length = 0
#' )
#' q <- q + geom_label(
#'   data = csmaps::nor_county_position_geolabels_b2024_split_dt[repel==FALSE],
#'   mapping = aes(x = long, y = lat, label = location_code),
#'   size = 3,
#'   label.size = 0.1,
#'   label.r = grid::unit(0, "lines")
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#'
#' # 2020 borders
#' library(ggplot2)
#' q <- ggplot(mapping = aes(x = long, y = lat))
#' q <- q + csmaps::annotate_oslo_nor_map_bxxxx_split_dt()
#' q <- q + geom_polygon(
#'   data = csmaps::nor_county_map_b2020_split_dt,
#'   mapping = aes(group = group),
#'   color = "black",
#'   fill = "white",
#'   linewidth = 0.4
#' )
#' q <- q + theme_void()
#' q <- q + coord_quickmap()
#' q
#' @name nor_county_map_bxxxx_split_dt
"nor_county_map_b2024_split_dt"

#' @name nor_county_map_bxxxx_split_dt
"nor_county_map_b2020_split_dt"

#' @rdname nor_county_map_bxxxx_split_dt
"nor_county_position_geolabels_b2024_split_dt"

#' @rdname nor_county_map_bxxxx_split_dt
"nor_county_position_geolabels_b2020_split_dt"

#' Annotate a split county map with an Oslo label box
#'
#' Returns two \code{ggplot2::annotate()} layers: a white rectangle spanning
#' longitude 0.5 to 3.9 and latitude 58.9 to 61.4, and the text "Oslo" at
#' longitude 2.2, latitude 59.15. Those bounds enclose the magnified Oslo copy
#' in \code{nor_county_map_b2024_split_dt} and
#' \code{nor_county_map_b2020_split_dt}. Add the list to a \pkg{ggplot2} plot
#' with \code{+}, before the \code{geom_polygon()} that draws the map.
#'
#' The municipality split maps carry no magnified Oslo copy, so this annotation
#' draws an empty box on them.
#'
#' @return A list of two \code{ggplot2} layer objects (a rectangle and a text
#'   annotation). Add the list directly to a ggplot with \code{+}.
#'
#' @rdname nor_county_map_bxxxx_split_dt
#' @export
annotate_oslo_nor_map_bxxxx_split_dt <- function() {
  list(
    # ggplot2::annotate(
    #   "rect",
    #   xmin = 0.5,
    #   xmax = 3.9,
    #   ymin = 58.9,
    #   ymax = 61.4,
    #   alpha = .2,
    #   fill = "grey"
    # ),
    ggplot2::annotate(
      "rect",
      xmin = 0.5,
      xmax = 3.9,
      ymin = 58.9,
      ymax = 61.4,
      fill = "white",
      color = "black"
    ),
    ggplot2::annotate(
      "text",
      x = 2.2,
      y = 59.15,
      label = "Oslo"
    )
  )
}
