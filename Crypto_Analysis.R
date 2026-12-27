# CRYPTO ANALYSIS
# Independent project

packages <- c("dplyr", "tidyr", "readr", "readxl",
              "lubridate", "ggplot2", "openxlsx")

missing_packages <- packages[
  !vapply(packages, requireNamespace, quietly = TRUE,
    FUN.VALUE = logical(1))
]

if (length(missing_packages)) {
  install.packages(missing_packages,
    repos = "https://cloud.r-project.org")
}

invisible(lapply(packages, library, character.only = TRUE))

project_dir <- normalizePath(
  dirname(sys.frame(1)$ofile),
  winslash = "/",
  mustWork = FALSE)

raw_dir <- file.path(project_dir, "data", "raw")
processed_dir <- file.path(project_dir, "data", "processed")
output_dir <- file.path(project_dir, "outputs")

dir.create(processed_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

message("Crypto analysis project ready.")
