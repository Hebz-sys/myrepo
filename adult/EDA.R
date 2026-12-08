install.packages("tidyverse")
library(tidyverse)


# Import Adult Income dataset

adult <- read_csv(
  "adult.data",
  col_names = FALSE,
  na = "?",
  trim_ws = TRUE,
  show_col_types = FALSE
)

# Give the variables meaningful names

names(adult) <- c(
  "age",
  "workclass",
  "fnlwgt",
  "education",
  "education_num",
  "marital_status",
  "occupation",
  "relationship",
  "race",
  "sex",
  "capital_gain",
  "capital_loss",
  "hours_per_week",
  "native_country",
  "income"
)

# Convert categorical variables into factors

adult <- adult %>%
  mutate(across(
    c(workclass, education, marital_status, occupation,
      relationship, race, sex, native_country, income),
    as.factor
  ))

# Check the resulting dataset

glimpse(adult)

# Display the dataset in RStudio

View(adult)

glm(income ~ education, data = adult, family = binomial(link="logit"))
