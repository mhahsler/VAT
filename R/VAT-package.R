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

#' @keywords internal
#'
#' @section Key functions:
#' - Visual assessment of cluster tendency: [VAT()] and [iVAT()] (minimax path
#'   distances). For large data sets use the scalable versions [sVAT()] and
#'   [siVAT()] which use structure preserving sampling.
#' - Estimating the number of clusters from the ordered dissimilarity matrix:
#'   [VATdt()] and [VATdt_k()] (diagonal tracing).
#' - Cophenetic VAT for hierarchical clustering: [copheneticVAT()].
#' - Distance transformations that make clusters easier to see:
#'   [dist_path()], [dist_cophenetic()], [dist_gaussian_kernel()],
#'   [dist_isolation_kernel()], [dist_snn()] and [dist_cor()] (see
#'   [dist_transform]). They can be used as `dist_measure` in the plots here and
#'   in [seriation::dissplot()] and [seriation::hmap_dist()].
#' - Inspecting the order: [profile_plot()] and [seriation::order_plot()].
#' - `ggplot2` versions: [ggVAT()], [ggiVAT()], [ggsVAT()], [ggsiVAT()],
#'   [ggcopheneticVAT()], [ggprofile_plot()] and [seriation::ggorder_plot()].
#'
#' The orders are created by seriation methods from package \pkg{seriation}
#' (see [seriation::seriate()]), most importantly the minimum spanning tree order
#' of method `"MST"`. Sampling methods and distance transformations are
#' provided by \pkg{seriation} (see [seriation::sample_methods] and
#' [dist_transform]).
#'
#' **Note:** The package \pkg{seriation} also contains the simple functions
#' [seriation::VAT()], [seriation::iVAT()], [seriation::ggVAT()] and
#' [seriation::ggiVAT()]. The functions with the same names in this package
#' extend them with sampling, sample weights, other distance measures, and
#' return the order and the used sample. Because \pkg{VAT} depends on
#' \pkg{seriation}, the functions in this package are found first.
#'
#' @references
#' Bezdek, J.C. and Hathaway, R.J. (2002). VAT: A tool for visual assessment of
#' (cluster) tendency. _Proceedings of the 2002 International Joint Conference
#' on Neural Networks (IJCNN '02)_, 3:2225--2230. \doi{10.1109/IJCNN.2002.1007487}
#'
#' Michael Hahsler, Kurt Hornik, and Christian Buchta (2008). Getting things in
#' order: An introduction to the R package seriation. _Journal of Statistical
#' Software,_ 25(3):1--34. \doi{10.18637/jss.v025.i03}
#'
#' @useDynLib VAT, .registration = TRUE
#' @importFrom graphics plot text title
#' @importFrom utils head tail
#' @importFrom stats reorder as.dist hclust runif rnorm dist order.dendrogram prcomp
#' @importFrom seriation blues find_order get_method get_order
#'   get_seriation_method ggpimage permute pimage sample_mmrs sample_random
#'   ser_permutation_vector seriate
"_PACKAGE"

# variables used in ggplot2::aes()
utils::globalVariables(c("y", "xend", "yend", "position", "profile", "center", "label", "cut"))
