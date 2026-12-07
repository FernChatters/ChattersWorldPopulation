
library(tidyverse)
library(rvest)

# Read in and scrape the data.  Do some cleaning/verification
url = 'https://en.wikipedia.org/wiki/FIFA_World_Cup_records_and_statistics'
page <- read_html(url)

Tournament_Table <-
  page %>%
  html_nodes('table') %>%
  .[[1]] %>%
  html_table(header=FALSE, fill=TRUE)

Goal_Scoring_Table <-
  page %>%
  html_nodes('table') %>%
  .[[12]] %>%
  html_table(header=FALSE, fill=TRUE)

Attendance_Table <-
  page %>%
  html_nodes('table') %>%
  .[[17]] %>%
  html_table(header=FALSE, fill=TRUE)

Tournament_Table <- Tournament_Table %>%
  slice(-1 * 1) %>%
  select(c(1, 2)) %>%
  magrittr::set_colnames(c('Year', 'Hosts')) %>%
  slice(-24) %>%
  mutate(Year = as.numeric(Year))

Goal_Scoring_Table <- Goal_Scoring_Table %>%
  slice(-1 * 1) %>%
  select(c(1, 2, 3)) %>%
  magrittr::set_colnames(c('Year', 'Matches', 'Goals')) %>%
  slice(-c(12, 25)) %>%
  mutate(Matches = as.numeric(Matches)) %>%
  mutate(Goals = as.numeric(Goals)) %>%
  mutate(Year = as.numeric(Year))
Goal_Scoring_Table$Goals[23] <- 308

Attendance_Table <- Attendance_Table %>%
  slice(-1 * 1:2) %>%
  select(c(1, 3)) %>%
  magrittr::set_colnames(c('Year', 'Totalattendance')) %>%
  slice(-c(24, 25)) %>%
  mutate(Totalattendance = str_replace_all(Totalattendance, pattern=',', replacement='')) %>%
  mutate(Totalattendance = as.numeric(Totalattendance)) %>%
  mutate(Year = as.numeric(Year))
Attendance_Table$Totalattendance[23] <- 6810966

World_Cup <- full_join(Tournament_Table, Goal_Scoring_Table)
World_Cup <- full_join(World_Cup, Attendance_Table)
World_Cup$Averageattendance <- round(World_Cup$Totalattendance/World_Cup$Matches, 0)

World_Cup <- World_Cup %>%
  mutate(WorldCup = paste(Year, Hosts)) %>%
  mutate(WorldCup = str_replace_all(WorldCup, pattern='\\s+', replacement='')) %>%
  select(-c(Year, Hosts)) %>%
  relocate(WorldCup)

# Save the data frame to the data/ directory as World_Cup.rda
usethis::use_data(World_Cup)
