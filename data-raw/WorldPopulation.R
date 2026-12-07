
library(tidyverse)
library(readxl)

# Read in the data.  Do some cleaning/verification
WorldPopulation <- read_excel('data-raw/World_Population.xlsx', sheet = 'ESTIMATES', skip = 16) %>%
  filter(Type == "Country/Area") %>%
  select(`Region, subregion, country or area *`, as.character(1950:2020)) %>%
  pivot_longer(as.character(1950:2020), names_to = "Year", values_to = "Population") %>%
  rename(Country = `Region, subregion, country or area *`) %>%
  mutate(Year = as.numeric(Year)) %>%
  mutate(Population = as.numeric(Population))

# Save the data frame to the data/ directory as WorldPopulation.rda
usethis::use_data(WorldPopulation)
