# PA 446 Final Project
# Chicago 311 API Exploration
# Author: Pablo R Valenzuela


# Used libraries 

library(jsonlite)
library(dplyr)

# Chicago 311 API endpoint

base_url <- "https://data.cityofchicago.org/resource/v6vf-nfxy.json"

# Retrieve an exploratory sample

api_sample <- jsonlite::fromJSON(base_url)

# Identify sanitation related request categories

sanitation_sample <- api_sample %>%
  filter(grepl(
    "sanitation|garbage|trash|refuse|dump|waste",
    sr_type,
    ignore.case = TRUE
  ))

# Display category counts to check

print(
  sanitation_sample %>%
    count(sr_type, sort = TRUE)
)