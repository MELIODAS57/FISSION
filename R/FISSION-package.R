#' @title Nuclear Fission Simulation and Fundamental Calculations
#'
#' @description
#' The \code{FISSION} package is a didactic and functional toolkit designed
#' to simplify the modeling and quantitative analysis of the nuclear fission
#' chain reaction.
#'
#' It addresses the complexity challenge by offering two core functionalities:
#'
#' \itemize{
#'   \item \strong{Energy Calculations:} Automates the conversion of mass defect
#'   (the mass "loss") into released energy (in Mega electron-volts, MeV),
#'   based on Einstein's relation \eqn{E = \Delta m c^2}.
#'   \item \strong{Chain Simulation:} Models the exponential growth of fissions
#'   and energy based on the neutron multiplication factor \eqn{k},
#'   with adapted visualization tools (linear and logarithmic scales).
#' }
#'
#' Key functions include:
#' \itemize{
#'   \item \code{\link{calculer_energie_MeV}} : Calculates the energy released for specific reactant and product masses.
#'   \item \code{\link{simuler_chaine_optim}} : Simulates, calculates, and plots the chain reaction over multiple generations.
#' }
#'
#' @docType package
#' @name FISSION-package
#' @aliases FISSION
#' @author DJIMENE MAFO JOY DIVIN, Mr.NGNEUMEU
#' @import ggplot2
#' @import utils
#' @keywords physics nuclear simulation
"_PACKAGE"

## usethis namespace: start
#' @importFrom ggplot2 ggplot geom_line geom_point labs aes scale_y_log10 theme_minimal
#' @importFrom utils head tail
## usethis namespace: end
NULL
