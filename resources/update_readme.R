library(tidyverse)
library(optparse)

##### FUNCTIONS

fill_README <- function(donor, start, end) {
  # matches the markers with nothing (or only whitespace) between them
  readme_block <- str_c("(?s)", str_escape(start), ".*?", str_escape(end))
  
  md     <- read_file("README.md")
  insert <- read_file(str_replace(donor, ".qmd", ".md")) |> str_trim() # Remove whitespace
  loc    <- str_locate(md, readme_block)
  
  if (is.na(loc[1, "start"])) {
    warning("No empty block found; writing file unchanged.")
  } else {
    str_sub(md, loc[1, "start"], loc[1, "end"]) <-
      str_c(start, "\n", insert, "\n", end)
  }
  write_file(md, "README.md")
}

##### EXECUTE

option_list <- list(make_option(c("-d", "--donor")), make_option(c("-s", "--start")), make_option(c("-e", "--end")))
opt <- parse_args(OptionParser(option_list = option_list))

if (is.null(opt$donor)) {
  stop("Missing donor file required.", call. = FALSE)
}
if (is.null(opt$start)) {
  stop("Missing START flag required.", call. = FALSE)
}
if (is.null(opt$end)) {
  stop("Missing END flag required.", call. = FALSE)
}

fill_README(donor = opt$donor,
            start = opt$start,
            end = opt$end)

# For testing:
testfunction <- function() {
  fill_README(donor = "_learning_objectives.md",
              start = "<!-- LO:START -->",
              end = "<!-- LO:END -->")
}
