# Unequal Service? Examining Sanitation Complaint Resolution Times Across Chicago Communities

**PA 446 Final Project**  
**Author:** Pablo R. Valenzuela  
**University of Illinois Chicago**  
**December 2026**

## Project Overview

This project examines geographic differences in sanitation-related
311 service request closure times across Chicago community areas
during 2024 and 2025.

The analysis focuses on three sanitation complaint categories:

- Fly Dumping Complaint
- Missed Garbage Pick-Up Complaint
- Sanitation Code Violation

The project uses publicly available administrative data from the
Chicago Data Portal to examine closure patterns, geographic
differences and factors associated with timely service closure.

## Research Question

Do sanitation-related 311 service requests experience different
closure times across Chicago community areas?

## Data Source

**Dataset:** Chicago 311 Service Requests  
**Provider:** City of Chicago Data Portal

https://data.cityofchicago.org/Service-Requests/311-Service-Requests/v6vf-nfxy

The original analytical dataset contains 72,819 service requests
submitted during 2024 and 2025.

After excluding canceled requests, open requests and completed
requests missing community area information, the cleaned dataset
contains 72,562 observations.

The data was initially explored through the Chicago Data Portal
API. The full analytical dataset was subsequently obtained through
a filtered CSV export.

## Project Structure

- `data/`: Original CSV and cleaned RDS datasets.
- `scripts/01_clean_311_data.R`: Data cleaning and preparation.
- `reports/PA446_Final_Paper.Rmd`: Research analysis and report.
- `README.md`: Project documentation and execution instructions.

## Required R Packages

The following R packages are required:

- readr
- dplyr
- lubridate
- jsonlite
- ggplot2
- rpart
- rpart.plot
- knitr

Install any missing packages using:

```r
install.packages(c(
  "readr",
  "dplyr",
  "lubridate",
  "jsonlite",
  "ggplot2",
  "rpart",
  "rpart.plot",
  "knitr"
))
```

The R Markdown report also requires the `rmarkdown` package
and an available HTML rendering environment.

## Reproducibility Instructions

To reproduce the analysis, follow these steps in order:

### Step 1: Open the RStudio Project

Open the `.Rproj` file in RStudio.

Ensure that the project root is the working directory.

### API Exploration 

The script `scripts/00_explore_311_api.R` demonstrates
programmatic access to the Chicago 311 API and identifies
sanitation related request categories.

Run from the project root:

```r
source("scripts/00_explore_311_api.R")

```

This exploratory script retrieves an API sample.
The full analytical dataset was obtained through a filtered
CSV export and is reproduced using the cleaning script.


### Step 2: Prepare the Data

Run the cleaning script:

```r
source("scripts/01_clean_311_data.R")
```

This script:

1. Imports the original CSV.
2. Converts creation and closure dates.
3. Removes canceled, open and geographically incomplete requests.
4. Calculates resolution time in days.
5. Creates the seven day closure outcome.
6. Saves `data/311_sanitation_clean.rds`.

### Step 3: Generate the Research Report

Open:

`reports/PA446_Final_Paper.Rmd`

Click **Knit** to generate the HTML report.

Alternatively, from the project root, run:

```r
rmarkdown::render(
  "reports/PA446_Final_Paper.Rmd"
)
```

The report includes descriptive statistics, three visualizations,
two decision-tree models, confusion matrices and a comparison
of model performance.

### Step 4: Verify the Results

The cleaned dataset should contain:

- 72,562 observations.
- 24,402 requests closed after seven days.
- 48,160 requests closed within seven days.

The decision-tree models use an 80/20 training and testing split
with `set.seed(434)` for identical reproducibility.

## Key Findings

- Overall median sanitation complaint closure time was approximately
  3.7 days.
- North Lawndale, East Garfield Park and West Garfield Park
  experienced substantially longer median closure times.
- Approximately 66.4% of completed complaints were closed within
  seven days.
- Model 1 achieved approximately 74.7% classification accuracy.
- Model 2 achieved approximately 76.2% classification accuracy.
- Model 1 demonstrated higher specificity in identifying complaints
  that took longer than seven days.

## Limitations

The analysis uses administrative closure dates, which may not
always reflect when sanitation problems were physically resolved.

Additionally, 311 records represent reported concerns rather than
all sanitation issues occurring throughout Chicago.

The analysis does not establish whether geographic differences
are caused by socioeconomic conditions, staffing, resource
allocation, or other operational factors.

## Project Deliverables

- Reproducible data cleaning script.
- R Markdown research report.
- Rendered HTML report.
- GitHub repository with documentation.
- Separate reflection memo.


## Use of AI-Assisted Tools

Microsoft Copilot was used throughout the project as a
technical learning and troubleshooting resource.

AI assistance was particularly useful during data acquisition,
debugging R code, resolving API connection errors (it was very challenging), 
interpreting machine learning output and organizing the reproducible workflow.

AI assisted tools were also used to help draft and refine explanatory text 
and project documentation.

The code was executed and tested in RStudio and analytical
results were reviewed and interpreted as part of the project.
The final findings and conclusions are based on the Chicago
311 dataset rather than AI generated data.


## Author

Pablo R Valenzuela  
PA 446 Final Project  
December 2026