# Correction for R CMD Check notes: declaration of global variables used by ggplot2
# This line must be present in the R/simulation.R file, outside the function.
if(getRversion() >= "2.15.1") utils::globalVariables(c("Generation", "Energie_Cumulee_MeV"))


#' Optimized Nuclear Fission Chain Reaction Simulation
#'
#' Simulates the exponential growth of the number of fissions and the
#' energy released. Includes instantaneous energy (per generation).
#'
#' @param generations (Integer) The number of generations to simulate.
#' @param energie_par_fission (Numeric) Energy per fission (MeV). Default: 173 (typical recoverable energy).
#' @param k (Numeric) Multiplication factor. k=2.5 is typical for Uranium-235.
#' @param log_scale (Logical) If TRUE, uses a logarithmic scale for the Y-axis of the plot.
#' @return A data frame (tibble) containing the first 10 and the last 10 rows of the simulation.
#' @importFrom ggplot2 ggplot aes geom_line geom_point labs theme_minimal scale_y_log10
#' @importFrom utils head tail
#' @export
simuler_chaine_optim <- function(generations, energie_par_fission = 173, k = 2.5, log_scale = FALSE) {

  # 1. Pre-allocation of vectors
  gens <- 1:generations
  fissions_par_gen <- numeric(generations)

  # 2. Loop simulation (discrete calculation of instantaneous fissions)
  fissions_precedentes <- 1

  for (i in seq_along(gens)) {
    actuelles <- round(fissions_precedentes * k)
    if (actuelles < 1) actuelles <- 0
    fissions_par_gen[i] <- actuelles
    fissions_precedentes <- actuelles
  }

  # 3. Vectorized calculations (Cumulative fissions and Energy)
  fissions_cumulees <- cumsum(fissions_par_gen)
  energie_instantanee <- fissions_par_gen * energie_par_fission
  energie_cumulee <- cumsum(energie_instantanee)

  # Creation of the COMPLETE Data Frame
  resultats_complets <- data.frame(
    Generation = gens,
    Fissions_Instantanees = fissions_par_gen,
    Fissions_Cumulees = fissions_cumulees,
    Energie_Instantanee_MeV = energie_instantanee,
    Energie_Cumulee_MeV = energie_cumulee
  )

  # 4. Visualization (based on complete results)
  # Uses global variables declared above
  p <- ggplot2::ggplot(resultats_complets, ggplot2::aes(x = Generation, y = Energie_Cumulee_MeV)) +
    ggplot2::geom_line(color = "#E63946", linewidth = 1.2) +
    ggplot2::geom_point(size = 2, color = "#1D3557") +
    ggplot2::labs(
      title = paste("Chain Reaction Simulation (k =", k, ")"),
      subtitle = paste("Total energy released after", generations, "generations"),
      x = "Generation",
      y = "Cumulative Energy (MeV)"
    ) +
    ggplot2::theme_minimal()

  if (log_scale) {
    p <- p + ggplot2::scale_y_log10() +
      ggplot2::labs(y = "Cumulative Energy (MeV) - Log Scale")
  }

  print(p)

  # 5. Preparation of output (Displaying the first 10 and last 10 rows)

  # Check: if the number of generations is too small (<= 20), return everything.
  if (generations <= 20) {
    message("Fewer than 20 generations: displaying the full table.")
    return(resultats_complets)
  }

  # Extract the first 10 rows
  head_df <- utils::head(resultats_complets, 10)

  # Create a separation row (Ellipsis)
  separation_row <- data.frame(
    Generation = "...",
    Fissions_Instantanees = "...",
    Fissions_Cumulees = "...",
    Energie_Instantanee_MeV = "...",
    Energie_Cumulee_MeV = "...",
    stringsAsFactors = FALSE
  )

  # Extract the last 10 rows
  tail_df <- utils::tail(resultats_complets, 10)

  # Combine the parts
  resultats_concis <- rbind(head_df, separation_row, tail_df)

  return(resultats_concis)
}
