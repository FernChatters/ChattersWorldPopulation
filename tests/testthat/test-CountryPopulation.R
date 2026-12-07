# Add a unit test to the package to check if a country name entered is in the cleaned data file `WorldPopulation`.
# If the country is not present, then the function `CountryPopulation` should return an error.
test_that("Country name entered is in the WorldPopulation data", {
  expect_error(CountryPopulation("Atlantis"), "Country not found in the dataset")
  expect_error(CountryPopulation("Wakanda"), "Country not found in the dataset")
  expect_error(CountryPopulation("Narnia"), "Country not found in the dataset")
})
