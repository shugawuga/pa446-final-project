# ============================================================
# PA 446 Final Project
# Step 19: Reproducible Data Cleaning
# Author: Pablo R Valenzuela
# ============================================================

# 1. Load required packages
library(readr)
library(dplyr)
library(lubridate)

# 2. Import original Chicago 311 dataset
sanitation_data <- read_csv(
  "data/311_sanitation_2024_2025.csv",
  show_col_types = FALSE
)

# 3. Confirm original dataset dimensions
print(dim(sanitation_data))

# 4. Convert dates and clean observations
sanitation_clean <- sanitation_data %>%
  mutate(
    created_datetime = mdy_hms(CREATED_DATE),
    closed_datetime = mdy_hms(CLOSED_DATE)
  ) %>%
  filter(
    STATUS == "Completed",
    !is.na(created_datetime),
    !is.na(closed_datetime),
    !is.na(COMMUNITY_AREA)
  ) %>%
  mutate(
    resolution_days = as.numeric(
      difftime(
        closed_datetime,
        created_datetime,
        units = "days"
      )
    ),
    quick_resolve = if_else(
      resolution_days <= 7,
      1L,
      0L
    )
  )

# 5. Confirm cleaned dataset dimensions
print(dim(sanitation_clean))

# 6. Verify resolution times
print(summary(sanitation_clean$resolution_days))

# 7. Verify seven-day closure distribution
print(
  sanitation_clean %>%
    count(quick_resolve)
)

# 8. Save cleaned dataset
saveRDS(
  sanitation_clean,
  "data/311_sanitation_clean.rds"
)

# 9. Confirm file was saved
print(
  file.exists("data/311_sanitation_clean.rds")
)





