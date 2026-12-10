here::i_am(
  "scripts/03_render_report.R"
)

WHICH_CONFIG <- Sys.getenv("WHICH_CONFIG")

if (WHICH_CONFIG == "") {
  WHICH_CONFIG <- "default"
}

config_list <- config::get(
  config = WHICH_CONFIG
)

report_filename <- paste0(
  "report_",
  WHICH_CONFIG,
  ".html"
)
rmarkdown::render(
  here::here("report.Rmd"), output_file = report_filename
)