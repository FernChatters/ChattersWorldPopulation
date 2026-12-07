#' Plot the population of a UN country over time using the WorldPopulation dataset given a country name.
#'
#' @param Country_Name The name of the country to plot
#' @return A ggplot line graph
#' @examples
#' CountryPopulation("United States of America")
#' CountryPopulation("China")
#' @export
CountryPopulation <- function(Country_Name)
{
  if(!(Country_Name %in% WorldPopulation$Country))
  {
    stop("Country not found in the dataset")
  }

  Plot_Country <- WorldPopulation %>%
    filter(Country == Country_Name)

  ggplot(data = Plot_Country, aes(x = Year, y = Population)) +
    geom_line(linewidth = 1) +
    labs(title = Country_Name, x = "Year", y = "Population (thousands)")
}
usethis::use_testthat()
