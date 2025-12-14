#' Calculate Energy Released by Fission via Mass Defect
#'
#' Calculates the energy released by a single fission reaction based on the
#' difference in mass between the reactants and the products (the mass defect).
#'
#' @param masse_reactifs (Numeric) Total mass of the initial nuclei (e.g., U-235 + neutron) in atomic mass units (u).
#' @param masse_produits (Numeric) Total mass of the fission products (e.g., Ba-144 + Kr-89 + 3 neutrons) in atomic mass units (u).
#'
#' @return The energy released by fission in Mega electron-volts (MeV).
#' @export
calculer_energie_MeV <- function(masse_reactifs, masse_produits) {

  # Essential conversion constant:
  # The famous E=mc^2 formula is used with the known conversion:
  # 1 atomic mass unit (u) of mass defect is equivalent to 931.5 MeV of energy.
  constante_conversion_MeV_par_u <- 931.5

  # 1. Calculate the mass defect (in u)
  # This is the mass that was "converted" into energy (E = mc^2)
  defaut_masse <- masse_reactifs - masse_produits

  # 2. Convert the mass defect to energy (MeV)
  energie_liberee_MeV <- defaut_masse * constante_conversion_MeV_par_u

  # Ensure the result is positive, otherwise the reaction is not possible (Exothermic)
  if (energie_liberee_MeV < 0) {
    warning("The mass defect is negative. The released energy is zero or the reaction is endothermic.")
    return(0)
  }

  return(energie_liberee_MeV)
}
