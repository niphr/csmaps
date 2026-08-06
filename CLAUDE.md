# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working
with code in this repository.

## Package Overview

csmaps is an R package that provides preformatted maps of Norway at
county, municipality, and ward (Oslo only) levels for multiple
redistricting periods (2017, 2019, 2020, 2024). The package enables
rapid creation of choropleth maps without requiring geolibraries.

## Core Architecture

### Data Generation Pipeline

The package follows a systematic data processing workflow:

1.  **Source data processing** (`data-raw/` scripts): Raw geographic
    data is processed from Geonorge and other sources
2.  **Data transformation**: Geographic boundaries are converted to
    data.table and sf formats
3.  **Multiple layouts**: Each dataset is provided in different layouts:
    - `default`: Standard Norway outline
    - `split`: Separated regions for better visibility
    - `insert_oslo`: Special layout with Oslo ward inset

### Map Data Structure

All map datasets follow consistent naming conventions: -
`nor_county_map_bYYYY_LAYOUT_FORMAT` (counties) -
`nor_municip_map_bYYYY_LAYOUT_FORMAT` (municipalities) -
`oslo_ward_map_bYYYY_LAYOUT_FORMAT` (Oslo wards) -
`nor_xxx_position_title_insert_oslo_bYYYY_insert_oslo_dt` (positioning
data)

Where: - `YYYY` = redistricting year (2017, 2019, 2020, 2024) - `LAYOUT`
= default, split, or insert_oslo - `FORMAT` = dt (data.table) or sf
(simple features)

### Data Processing Functions

Key generation functions in `data-raw/`: -
`gen_nor_county_position_geolabels()`: Creates label positioning data -
Geographic boundary processing for each administrative level -
Coordinate transformations and layout adjustments

## Development Commands

``` r
# Load package during development
devtools::load_all(".")

# Generate documentation
devtools::document()

# Basic package check
devtools::check()

# CRAN compliance check (required)
R CMD check . --as-cran

# Build and install
devtools::build()
devtools::install()
```

## Testing Structure

Basic test framework in `tests/testthat/`. Current tests are minimal
placeholders that should be expanded to validate: - Map data integrity
across different years - Coordinate accuracy and completeness - Proper
data.table and sf format structures

## Data File Management

Large geographic datasets stored in `data/` use `.rda` format with `xz`
compression. Files in `data-raw/files/` contain source geographic data
in various formats (GeoJSON, Shapefile).

## Package Documentation

Uses pkgdown for website generation with the cstemplate template.
Documentation includes: - Function reference with runnable examples -
Vignettes demonstrating map usage and customization - Interactive map
examples using leaflet

## Key Dependencies

- `data.table`: Core data manipulation
- `ggplot2`: Map visualization
- `sf`: Spatial data handling (suggested)
- `leaflet`: Interactive maps (suggested)

## Version Management

Update version in DESCRIPTION using YY.M.D format (remove leading
zeroes) and maintain NEWS.md changelog for each release.

## Licensing

This package is `MIT + file LICENSE`. Two files carry the licence and
they MUST agree with each other:

- `LICENSE` holds exactly two lines, `YEAR:` and `COPYRIGHT HOLDER:`.
  CRAN requires that shape for `MIT + file LICENSE`. Do not put the
  licence text there.
- `DESCRIPTION` `Authors@R` MUST name the same holder, with
  `role = "cph"`.

The copyright holder for this package is **Folkehelseinstituttet**.

**Check the year at the start of each calendar year, and whenever you
edit `DESCRIPTION`.** Nothing in `R CMD check` tests the copyright year,
so a stale one goes unnoticed indefinitely. A fleet sweep on 2026-08-06
found years of 2021, 2023 and 2025 still in place across 15 packages,
and not one package declared a `cph` role at all.

Check both in one step:

``` r
readLines("LICENSE")
a <- unclass(eval(parse(text = read.dcf("DESCRIPTION")[1, "Authors@R"])))
Filter(function(p) "cph" %in% p$role, a)
```
