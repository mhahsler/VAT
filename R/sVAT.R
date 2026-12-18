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

#' Scalable VAT (sVAT and siVAT)
#'
#' Scalable visual assessment of cluster tendency for large data sets
#' (sVAT; Hathaway et al, 2006) and its improved version (siVAT) that
#' uses minimax path distances like [iVAT()].
#'
#' The full dissimilarity matrix of a large data set is too large to calculate
#' and to show. sVAT and siVAT therefore apply [VAT()] and [iVAT()] to a sample
#' of the objects that is drawn using maximin random sampling (MMRS, see
#' [seriation::sample_mmrs()]). In contrast to a simple random sample, MMRS
#' keeps objects from small clusters and outliers in the sample, so that the
#' number of clusters in the plot is not underestimated.
#'
#' A single number for `sample` is the size of an MMRS sample. A vector of
#' object indices or a function that creates the sample can also be used (see
#' [VAT()]). The sample weights are used to draw cells with a size
#' proportional to the number of objects they represent (see argument
#' `use_sample_weights` and the section on proportional cell size in [VAT()]).
#'
#' @family plots
#'
#' @inheritParams VAT
#' @param sample the size of the maximin random sample, a vector of object
#'   indices, or a function that takes the data and returns the sample.
#' @param main title of the plot.
#' @param ... further arguments are passed on to [VAT()] or [iVAT()], and for
#'   the ggplot2 versions to [ggVAT()] or [ggiVAT()].
#'
#' @returns `sVAT()` and `siVAT()` return invisibly the list described for
#'   [VAT()] (with the attribute `plot`). `ggsVAT()` and `ggsiVAT()` return a
#'   [ggplot2::ggplot()] object.
#'
#' @author Michael Hahsler
#' @references
#' Hathaway, R.J., Bezdek, J.C., and Huband, J.M. (2006): Scalable visual
#' assessment of cluster tendency for large data sets. *Pattern Recognition,*
#' 39(7), 1315--1324. \doi{10.1016/j.patcog.2006.02.011}
#' @keywords cluster manip
#' @examples
#' set.seed(2)
#'
#' ## data with small clusters and outliers
#' x <- create_mixture_data(10000, k = 3, size = c(10, 10, 1), outliers = 10)
#' plot(x)
#'
#' sVAT(x, sample = 50, use_sample_weights = FALSE)
#'
#' ## cells sized proportional to the number of objects they represent
#' o <- sVAT(x, sample = 50, use_sample_weights = TRUE)
#'
#' ## the resulting order can be visualized
#' order_plot(x, order = o)
#'
#' siVAT(x)
#'
#' ## ggplot2 versions
#' if (require("ggplot2")) {
#'   ggsVAT(x, sample = 50)
#' }
#' @export
sVAT <- function(x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  use_sample_weights = 500,
  main = "sVAT plot",
  ...) {
  sample <- .mmrs_sample(sample, dist_measure)
  r <- VAT(x,
    upper_tri = upper_tri,
    lower_tri = lower_tri,
    sample = sample,
    dist_measure = dist_measure,
    use_sample_weights = use_sample_weights,
    main = main,
    ...)
  attr(r, "plot") <- "sVAT"
  invisible(r)
}

#' @rdname sVAT
#' @export
siVAT <- function(x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  use_sample_weights = 500,
  main = "siVAT plot",
  ...) {
  sample <- .mmrs_sample(sample, dist_measure)
  r <- iVAT(x,
    upper_tri = upper_tri,
    lower_tri = lower_tri,
    sample = sample,
    dist_measure = dist_measure,
    use_sample_weights = use_sample_weights,
    main = main,
    ...)
  attr(r, "plot") <- "siVAT"
  invisible(r)
}

## sVAT/siVAT: a single number is the size of an MMRS sample. NULL, a take
## vector or a function are used as is.
.mmrs_sample <- function(sample, dist_measure) {
  if (is.numeric(sample) && length(sample) == 1L && !is.na(sample))
    return(function(x) sample_mmrs(x, sample, dist_measure = dist_measure))
  sample
}

#' @rdname sVAT
#' @export
ggsVAT <- function(x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  ...) {
  ggVAT(x,
    upper_tri = upper_tri,
    lower_tri = lower_tri,
    sample = .mmrs_sample(sample, dist_measure),
    dist_measure = dist_measure,
    ...)
}

#' @rdname sVAT
#' @export
ggsiVAT <- function(x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  ...) {
  ggiVAT(x,
    upper_tri = upper_tri,
    lower_tri = lower_tri,
    sample = .mmrs_sample(sample, dist_measure),
    dist_measure = dist_measure,
    ...)
}
