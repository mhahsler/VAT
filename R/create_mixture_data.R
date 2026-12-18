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


#' Create Gaussian Mixture Data with Outliers
#'
#' `create_mixture_data()` creates data from a mixture of `k` spherical Gaussian
#' components with different sizes. The components are arranged on a circle
#' (`spacing` is its radius) in the first two dimensions. Optionally,
#' `outliers` can be added: they are drawn uniformly from the bounding
#' box of the component centers, expanded by `outlier_margin * spacing`,
#' rejecting locations closer than 4 standard deviations to a component center.
#' The data is useful to demonstrate the effect of sampling (e.g.,
#' [seriation::sample_mmrs()]) on small clusters and outliers.
#'
#' @family data
#'
#' @param n number of data points to create (including the outliers).
#' @param k number of Gaussian components.
#' @param size relative size (number of points) of components (length of k).
#' If `NULL` then all components have the same size.
#' @param sd standard deviation of the Gaussian components. A single value or
#' a value for each of the `k` components.
#' @param spacing the radius of the circle on which the centers of the
#' components are placed.
#' @param dim number of dimensions of the data. The components are arranged in
#' the first two dimensions.
#' @param outliers number of outliers (included in `n`).
#' @param outlier_margin how far outside the component centers outliers can
#' occur in units of `spacing`.
#' @returns a data.frame with the created data. The data has the attribute
#' `"id"` with the component each point belongs to (outliers have the id 0).
#'
#' @author Michael Hahsler
#' @seealso [create_lines_data()], [seriation::sample_mmrs()]
#' @keywords datasets
#' @examples
#' set.seed(1234)
#'
#' ## Gaussian mixture with 3 clusters of different size
#' x <- create_mixture_data(1000, k = 3, size = c(10, 5, 1))
#' plot(x, asp = 1, col = attr(x, "id") + 1)
#'
#' ## add outliers (id = 0 is shown in black)
#' x <- create_mixture_data(1000, k = 3, size = c(10, 5, 1), outliers = 5)
#' plot(x, asp = 1, col = attr(x, "id") + 1)
#' @export
create_mixture_data <- function(n = 1000,
  k = 3,
  size = NULL,
  sd = 1,
  spacing = 10,
  dim = 2,
  outliers = 0,
  outlier_margin = 2) {
  if (length(n) != 1L || n < 1 || length(k) != 1L || k < 1)
    stop("n and k need to be single numbers >= 1.")
  if (length(outliers) != 1L || outliers < 0 || outliers >= n)
    stop("outliers needs to be a single number between 0 and n - 1.")
  if (dim < 2)
    stop("dim needs to be at least 2.")
  if (k > n - outliers)
    stop("k needs to be at most the number of non-outlier points.")

  ## size of the components
  if (is.null(size))
    size <- rep(1, k)
  else if (length(size) != k)
    stop("length of size vector and k do not agree!")
  n_mix <- n - outliers
  size <- pmax(1L, round(size / sum(size) * n_mix))
  size[which.max(size)] <- size[which.max(size)] + (n_mix - sum(size))
  if (any(size < 1L))
    stop("n is too small for the sizes of the components.")

  if (length(sd) == 1L)
    sd <- rep(sd, k)
  if (length(sd) != k)
    stop("sd needs to be a single value or a value for each component.")

  ## component centers on a circle in the first 2 dimensions
  centers <- matrix(0, nrow = k, ncol = dim)
  if (k > 1L) {
    theta <- 2 * pi * (seq_len(k) - 1L) / k
    centers[, 1L] <- spacing * cos(theta)
    centers[, 2L] <- spacing * sin(theta)
  }

  ids <- rep(seq_len(k), times = size)
  x <- centers[ids, , drop = FALSE] +
    matrix(rnorm(n_mix * dim), ncol = dim) * sd[ids]

  ## outliers: uniform in the expanded bounding box, away from the components
  if (outliers > 0L) {
    lo <- apply(centers, 2L, min) - outlier_margin * spacing
    hi <- apply(centers, 2L, max) + outlier_margin * spacing
    min_dist <- 4 * max(sd)
    out <- matrix(NA_real_, nrow = 0L, ncol = dim)
    for (i in seq_len(1000L)) {
      cand <- sapply(seq_len(dim), function(j) runif(outliers, lo[j], hi[j]))
      cand <- matrix(cand, ncol = dim)
      d <- apply(cand, 1L, function(p) min(sqrt(colSums((t(centers) - p)^2))))
      out <- rbind(out, cand[d > min_dist, , drop = FALSE])
      if (nrow(out) >= outliers)
        break
    }
    if (nrow(out) < outliers)
      stop("Could not place the outliers. Increase outlier_margin.")
    x <- rbind(x, out[seq_len(outliers), , drop = FALSE])
    ids <- c(ids, rep(0L, outliers))
  }

  x <- as.data.frame(x)
  colnames(x) <- if (dim == 2L) c("x", "y") else paste0("x", seq_len(dim))

  ## randomize order
  o <- sample(nrow(x))
  x <- x[o, , drop = FALSE]
  rownames(x) <- seq_len(nrow(x))
  attr(x, "id") <- ids[o]

  x
}
