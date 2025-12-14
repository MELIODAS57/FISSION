test_that("calculer_energie_MeV converts units correctly (u -> MeV)", {
  # Simple case: 1 u of mass defect must yield exactly 931.5 MeV
  masse_reactifs <- 10.0
  masse_produits <- 9.0
  expected <- 931.5

  resultat <- calculer_energie_MeV(masse_reactifs, masse_produits)
  expect_equal(resultat, expected)
})

test_that("calculer_energie_MeV handles the impossible case (negative mass defect)", {
  # If products > reactants, the reaction is impossible (endothermic/non-spontaneous in this model)
  # We expect a Warning AND a result of 0
  expect_warning(calculer_energie_MeV(10, 11), "mass defect is negative")
  expect_equal(suppressWarnings(calculer_energie_MeV(10, 11)), 0)
})
