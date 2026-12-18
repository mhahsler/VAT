#######################################################################
# VAT - Visual Assessment of Clustering Tendency
# Copyright (C) 2026 Michael Hahsler
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along
# with this program; if not, write to the Free Software Foundation, Inc.,
# 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.

#' Create the Lines Data Set
#'
#' `create_lines_data()` recreates the lines data set used for [iVAT()] in
#' Havens and Bezdek (2012). It consists of three parallel, elongated clusters
#' (two with 40% and one with 20% of the points) that are hard to find with
#' centroid-based clustering but are visible in iVAT images.
#'
#' The same function is also available (deprecated) in package \pkg{seriation}.
#'
#' @param n number of data points to create.
#'
#' @returns a data.frame with the columns `x` and `y`. The attribute `id`
#'   contains the id of the line (1 to 3) of each point.
#'
#' @author Michael Hahsler
#' @seealso [iVAT()], [create_mixture_data()]
#' @references
#' Havens, T.C. and Bezdek, J.C. (2012): An Efficient Formulation
#' of the Improved Visual Assessment of Cluster Tendency (iVAT) Algorithm,
#' _IEEE Transactions on Knowledge and Data Engineering,_ **24**(5),
#' 813--822.
#' @family data
#' @keywords datasets
#' @examples
#' set.seed(1234)
#' x <- create_lines_data(250)
#' plot(x, asp = 1, col = attr(x, "id"))
#'
#' iVAT(x, main = "iVAT for Lines")
#' @export
create_lines_data <- function(n = 250) {
  n1 <- n / 5 * 2
  n2 <- n / 5
  n3 <- n / 5 * 2

  x1 <-
    data.frame(x = runif(n1, -5, 5), y = rnorm(n1, mean = 2, sd = .1))
  x2 <-
    data.frame(x = runif(n2, -3, 3), y = rnorm(n2, mean = 0, sd = .1))
  x3 <-
    data.frame(x = runif(n3, -5, 5), y = rnorm(n3, mean = -2, sd = .1))
  id <-
    c(rep(1, times = n1), rep(2, times = n2), rep(3, times = n3))


  x <- rbind(x1, x2, x3)
  o <- sample(nrow(x))
  x <- x[o,]
  id <- id[o]

  rownames(x) <- 1:nrow(x)
  attr(x, "id") <- id

  x
}
