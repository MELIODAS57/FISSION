test_that("simuler_chaine_optim returns the correct data structure", {
  # The function should return a data frame with the expected column names.
  df <- simuler_chaine_optim(generations = 5, k = 2.0)

  # Check that it is a data frame
  expect_s3_class(df, "data.frame")

  # Check the column names
  expected_names <- c("Generation", "Fissions_Instantanees", "Fissions_Cumulees",
                      "Energie_Instantanee_MeV", "Energie_Cumulee_MeV")
  expect_named(df, expected_names)
})

test_that("simuler_chaine_optim respects mathematical logic (k=1)", {
  # If k=1, the number of fissions must remain constant (1 -> 1 -> 1...)
  df <- simuler_chaine_optim(generations = 5, k = 1.0)

  # The last generation must have 1 instantaneous fission
  expect_equal(df$Fissions_Instantanees[5], 1)

  # The cumulative energy must be linear (5 generations * energy per fission)
  # Default energy is 173 MeV
  expect_equal(df$Energie_Cumulee_MeV[5], 5 * 173)
})

test_that("simuler_chaine_optim handles concise display for n > 20", {
  # If we request 100 generations, the function should NOT return 100 rows.
  # It should return 10 (head) + 1 (separation) + 10 (tail) = 21 rows.
  df_long <- simuler_chaine_optim(generations = 100, k = 1.1)

  expect_equal(nrow(df_long), 21)

  # Check the separation row (which should be "...")
  expect_equal(df_long$Generation[11], "...")
})

test_that("simuler_chaine_optim returns everything if n <= 20", {
  # If the number of generations is 15, the full data frame should be returned.
  df_court <- simuler_chaine_optim(generations = 15, k = 1.1)
  expect_equal(nrow(df_court), 15)
})
