#######################################################################
# VAT - Visual Assessment of Clustering Tendency
# Copyright (C) 2026 Michael Hahsler
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License, or
# any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.

## Internal helper functions copied from package seriation (GPL, Copyright
## Michael Hahsler, Christian Buchta and Kurt Hornik). They are not exported by
## seriation, so the code moved from seriation to this package uses its own copy.
## The name of the file in seriation is given for each function.

## from seriation: dissplot.R
.check_given_dist <- function(x, dist_measure) {
  if (!inherits(dist_measure, "dist") || inherits(x, "dist"))
    return(FALSE)
  n <- if (is.data.frame(x) || is.matrix(x)) nrow(x) else NA
  if (!identical(as.integer(attr(dist_measure, "Size")), as.integer(n)))
    stop("A dist object in 'dist_measure' needs to contain all rows of the data 'x'.",
      call. = FALSE)
  TRUE
}

## from seriation: dissplot.R
.check_take <- function(take, n, weight = NULL, method = NULL) {
  if (!is.numeric(take) || length(take) < 2L || anyNA(take) ||
      any(take != round(take)) || any(take < 1L) || any(take > n) ||
      anyDuplicated(take) > 0L)
    stop("'sample' needs to give at least 2 different object indices between 1 and ",
      n, ".", call. = FALSE)
  o <- order(take)
  take <- as.integer(take[o])
  if (length(take) == n)
    return(NULL)
  if (!is.null(weight) && length(weight) == length(take))
    attr(take, "weight") <- as.numeric(weight[o])
  attr(take, "sample_method") <- method
  take
}

## from seriation: sample_methods.R
.cluster_keep <- function(cluster, n, remove_outliers = FALSE,
  remove_small_clusters = NULL) {
  if (length(cluster) != n)
    stop("'cluster' needs to have one entry for each object.")
  if (anyNA(cluster))
    stop("'cluster' cannot contain missing values.")
  if (!is.null(remove_small_clusters) &&
      (length(remove_small_clusters) != 1L || !is.numeric(remove_small_clusters) ||
          is.na(remove_small_clusters) || remove_small_clusters < 1))
    stop("'remove_small_clusters' needs to be NULL or a single number >= 1.")

  keep <- seq_len(n)
  if (remove_outliers)
    keep <- keep[cluster[keep] != 0]
  if (!is.null(remove_small_clusters)) {
    cnt <- table(cluster[keep])
    small <- names(cnt)[cnt < remove_small_clusters]
    keep <- keep[!(as.character(cluster[keep]) %in% small)]
  }
  keep
}

## from seriation: dissplot.R
.dissplot_input <- function(x,
  cluster = NULL,
  sample = NULL,
  dist_measure = "euclidean",
  outliers = "sample",
  remove_small_clusters = NULL) {
  labels <- .unpack_labels(cluster)
  given <- .check_given_dist(x, dist_measure)

  if (outliers != "sample" || !is.null(remove_small_clusters)) {
    if (is.null(labels))
      stop("'outliers' and 'remove_small_clusters' need a clustering in 'cluster'.",
        call. = FALSE)
    is_dist <- inherits(x, "dist")
    n <- if (is_dist) attr(x, "Size") else nrow(x)
    keep <- .cluster_keep(labels, n, outliers == "remove", remove_small_clusters)
    if (length(keep) < 2L)
      stop("Fewer than 2 objects are left after removing outliers and small clusters.",
        call. = FALSE)
    if (length(keep) < n) {
      message("Removed ", n - length(keep), " of ", n,
        " objects (outliers or members of small clusters).")
      x <- if (is_dist) .rearrange_dist(x, keep) else x[keep, , drop = FALSE]
      if (given) dist_measure <- .rearrange_dist(dist_measure, keep)
      labels <- labels[keep]
      # a take vector refers to the objects in x before removal
      if (is.numeric(sample) && length(sample) > 1L) {
        sample <- match(sample, keep)
        sample <- sample[!is.na(sample)]
      }
      # clusters need to be numbered consecutively
      u <- sort(unique(labels))
      if (!identical(as.integer(u), seq_along(u)))
        labels <- match(labels, u)
    }
  }

  if (inherits(x, "dist"))
    return(.sample_dist(x, labels, sample, outliers))

  if (is.data.frame(x) || is.matrix(x)) {
    # x contains data
    s <- .sample_data(x, labels, sample, outliers)
    # a given dist object is subsetted to the sample (sampling happens first)
    d <- if (!given) .dist_data(s$x, dist_measure) else
      if (is.null(s$take)) dist_measure else .rearrange_dist(dist_measure, s$take)
    return(list(x = d, labels = s$labels, take = s$take, weight = s$weight,
      n = s$n, sample_method = s$sample_method))
  }

  stop("Argument 'x' needs to be a dist object, a data.frame or a matrix.")
}

## from seriation: dissplot.R
.dist_data <- function(x, dist_measure = "euclidean") {
  if (is.function(dist_measure)) {
    d <- dist_measure(x)
    if (is.matrix(d) && isTRUE(isSymmetric(unname(d))))
      d <- as.dist(d)
    if (!inherits(d, "dist") || attr(d, "Size") != nrow(x))
      stop("The function in 'dist_measure' needs to return a dist object ",
        "for the rows of the data.")
    return(d)
  }

  if (!is.character(dist_measure) || length(dist_measure) != 1L)
    stop("'dist_measure' needs to be the name of a distance measure or a function.")

  dist_measure <- match.arg(dist_measure,
    c("euclidean", "maximum", "manhattan", "canberra", "binary", "minkowski"))

  x <- as.matrix(x)
  if (!is.numeric(x))
    stop("The data needs to be numeric. Use a function in 'dist_measure' ",
      "(e.g., cluster::daisy) for other data types.")

  dist(x, method = dist_measure)
}

## from seriation: dissplot.R
.dist_label <- function(x, dist_measure = "euclidean", d = NULL) {
  method <- function(d) {
    m <- attr(d, "method")
    if (is.character(m) && length(m) == 1L) m else NULL
  }

  if (inherits(x, "dist"))
    return(if (!is.null(m <- method(x))) m else "given")
  if (is.character(dist_measure) && length(dist_measure) == 1L)
    return(dist_measure)
  if (!is.null(d) && !is.null(m <- method(d)))
    return(m)
  "custom"
}

## from seriation: dissplot.R
.dist_label_sub <- function(label) {
  label <- as.character(label)
  label <- paste0(toupper(substr(label, 1L, 1L)), substr(label, 2L, nchar(label)))
  # labels like "correlation distance" already name the distance
  if (grepl("distance$", label)) label else paste(label, "distance")
}

## from seriation: find_order.R
.find_order_vector <- function(order, d) {
  o <- find_order(d, order)
  method <- .order_method(o)
  o <- as.integer(get_order(o))
  if (length(o) != attr(d, "Size"))
    stop("The length of 'order' does not match the number of objects in 'x'.")
  structure(o, method = method)
}

## from seriation: AAA_color_palette.R
.gg_sequential_pal <- function(dist = FALSE, limits = NULL) {
  if (dist)
    ggplot2::scale_fill_gradient(low = scales::muted("blue"),
      high = "white",
      na.value = "white",
      limits = limits)
  else
    ggplot2::scale_fill_gradient(low = "white",
      high = scales::muted("blue"),
      na.value = "white",
      limits = limits)
}

## from seriation: ser_permutation_vector.R
.order_method <- function(o) {
  if (is.character(o) && length(o) == 1L)
    return(.registry_name(o))
  if (inherits(o, "ser_permutation") && length(o) == 1L)
    o <- o[[1L]]
  get_method(o)
}

## from seriation: find_order.R
.order_needs_seriation <- function(order)
  is.function(order) || is.character(order) || is.logical(order)

## from seriation: find_order.R
.order_sample <- function(order, n) {
  if (!is.list(order) || inherits(order, "ser_permutation") ||
      is.null(order[["order"]]) || is.null(order[["sample"]]))
    return(NULL)
  take <- order[["sample"]]
  m <- length(as.integer(order[["order"]]))
  if (!is.numeric(take) || length(take) != m || m >= n || anyNA(take) ||
      any(take < 1L) || any(take > n))
    return(NULL)
  take <- as.integer(take)
  w <- .order_weight(order, m)
  if (!is.null(w))
    attr(take, "weight") <- w
  attr(take, "sample_method") <- attr(order, "sample_method")
  take
}

## from seriation: ser_permutation_vector.R
.order_vector <- function(o, labels = NULL, method = NULL) {
  if (is.null(o))
    return(NULL)
  if (is.null(method))
    method <- .order_method(o)

  o <- as.integer(get_order(o))
  names(o) <- if (!is.null(labels)) labels[o] else NULL
  ser_permutation_vector(o, method = method)
}

## from seriation: find_order.R
.order_weight <- function(order, n) {
  if (!is.list(order) || inherits(order, "ser_permutation") ||
      is.null(order[["order"]]) || is.null(order[["weight"]]))
    return(NULL)
  w <- as.numeric(order[["weight"]])
  if (length(w) != n || anyNA(w))
    return(NULL)
  # the weights in the result of dissplot() are in the order of the plot
  if (inherits(order, "reordered_cluster_dissimilarity_matrix")) {
    w_orig <- numeric(n)
    w_orig[as.integer(order[["order"]])] <- w
    w <- w_orig
  }
  w
}

## from seriation: dissplot.R
.plot_weight <- function(take) {
  w <- attr(take, "weight")
  if (is.null(w) || length(w) != length(take) ||
      diff(range(w)) <= 1e-8 * max(w))
    return(NULL)
  w
}

## from seriation: permute.R (pure R version; seriation uses native code)
.rearrange_dist <- function (x, order) {
  order <- as.integer(order)
  m <- as.matrix(x)[order, order, drop = FALSE]
  d <- m[lower.tri(m)]

  labels <- if (is.null(labels(x)))
    NULL
  else
    labels(x)[order]

  structure(
    d,
    class   = "dist",
    Size    = length(order),
    Labels  = labels,
    Diag    = FALSE,
    Upper   = FALSE,
    method  = attr(x, "method")
  )
}

## from seriation: ser_permutation_vector.R
.registry_name <- function(method) {
  m <- tryCatch(get_seriation_method("dist", method), error = function(e) NULL)
  if (is.null(m)) method else m$name
}

## from seriation: dissplot.R
.sample_data <- function(x, labels = NULL, sample = NULL,
  outliers = "sample") {
  n <- nrow(x)

  if (!is.null(labels) && length(labels) != n)
    stop("Number of labels in 'cluster' does not match the number of rows of 'x'.")

  take <- .sample_take(n, sample, x, cluster = labels, outliers = outliers)
  if (is.null(take))
    return(list(x = x, labels = labels, take = NULL, n = n))

  weight <- .plot_weight(take)
  method <- attr(take, "sample_method")
  attributes(take) <- NULL
  list(x = x[take, , drop = FALSE], labels = .sample_labels(labels, take),
    take = take, weight = weight, n = n, sample_method = method)
}

## from seriation: dissplot.R
.sample_dist <- function(x, labels = NULL, sample = NULL,
  outliers = "sample") {
  n <- attr(x, "Size")

  if (!is.null(labels) && length(labels) != n)
    stop("Number of labels in 'cluster' does not match dimensions of 'x'.")

  take <- .sample_take(n, sample, x, cluster = labels, outliers = outliers)
  if (is.null(take))
    return(list(x = x, labels = labels, take = NULL, n = n))

  weight <- .plot_weight(take)
  method <- attr(take, "sample_method")
  attributes(take) <- NULL
  list(x = .rearrange_dist(x, take), labels = .sample_labels(labels, take),
    take = take, weight = weight, n = n, sample_method = method)
}

## from seriation: dissplot.R
.sample_index <- function(take, n)
  if (is.null(take)) seq_len(n) else as.integer(take)

## from seriation: dissplot.R
.sample_labels <- function(labels, take) {
  if (is.null(labels))
    return(NULL)

  labels_all <- labels
  labels <- labels[take]

  # clusters that are not in the sample
  u <- sort(unique(labels))
  missing <- setdiff(unique(labels_all), u)

  # clusters need to be numbered consecutively
  renumber <- !identical(as.integer(u), seq_along(u))
  if (renumber)
    labels <- match(labels, u)

  if (length(missing) > 0)
    warning(
      "The sample does not contain objects from all clusters (missing: ",
      paste(sort(missing), collapse = ", "), ").",
      if (renumber) " The remaining clusters were renumbered consecutively.",
      call. = FALSE
    )

  labels
}

## from seriation: sample_methods.R
.sample_method_label <- function(method) {
  if (is.null(method))
    return("user-defined")
  switch(method, random = "random", mmrs = "maximin random (MMRS)",
    kmeans = "k-means representative", d2 = "D2", leader = "leader",
    method)
}

## from seriation: dissplot.R
.sample_take <- function(n, sample, x = NULL, cluster = NULL,
  outliers = "sample") {
  if (is.function(sample) || (is.numeric(sample) && length(sample) > 1L)) {
    take <- if (!is.function(sample)) sample else {
      fa <- names(formals(sample))
      a <- list(x)
      if ("cluster" %in% fa) a$cluster <- cluster
      if ("outliers" %in% fa) a$outliers <- outliers
      do.call(sample, a)
    }
    method <- attr(take, "sample_method")
    weight <- attr(take, "weight")
    take <- .check_take(take, n, weight, method)
    if (is.null(take))
      return(NULL)
    message("Using a ", .sample_method_label(method), " sample of ",
      length(take), " of ", n,
      " objects. Use 'sample = NULL' to plot all objects.")
    return(take)
  }

  if (is.null(sample) || anyNA(sample))
    return(NULL)

  if (length(sample) != 1L || !is.numeric(sample) || sample < 2)
    stop("'sample' needs to be NULL or a single number >= 2.")

  sample <- as.integer(sample)
  if (n <= sample)
    return(NULL)

  message("Using a random sample of ", sample, " of ", n,
    " objects. Use 'sample = NULL' to plot all objects.")

  sample_random(x, sample, cluster = cluster, outliers = outliers)
}

## from seriation: dissplot.R
.unpack_labels <- function(labels) {
  if (is.list(labels) && !is.data.frame(labels)) {
    if (!is.null(labels[["cluster"]]))
      labels <- labels[["cluster"]]
    else if (!is.null(labels[["clustering"]]))
      labels <- labels[["clustering"]]
  }
  labels
}

## from seriation: AAA_check_installed.R
check_installed <- function (pkg,
    action = "install",
    message = NULL)
  {
    action <- match.arg(action, choices = c("install", "stop", "check"))

    if (!is.character(pkg))
      stop("`pkg` must be a package name or a vector of package names.")

    needs_install <-
      sapply(pkg, function(x)
        ! requireNamespace(x,
                           quietly = TRUE))

    if (action == "check")
      return(!any(needs_install))

      missing_pkgs <- pkg[needs_install]
      missing_pkgs_enum <- paste(missing_pkgs, collapse = ", ")

      info <-
        paste("The", missing_pkgs_enum,
          "package(s) is/are required.")

    if (any(needs_install)) {
      if (!interactive())
        stop(info)

      if (action == "install") {
        question <-
          "Would you like to install the package(s)?"
        cat(info, "\n", question, sep = '')
        if (utils::menu(c("Yes", "No")) != 1) {
          invokeRestart("abort")
        }

        utils::install.packages(missing_pkgs)
      } else {
        ### this is stop
        cat(info,
          "\n",
          message,
          sep = '')

        invokeRestart("abort")
      }
    }

    TRUE
  }



## from seriation: plot_order.R
## Add the class and the information that is shown by print.plot_order() to
## the list res returned by a plot. s is a list with the elements n and
## sample_method (the result of the sampling functions).
.plot_order <- function(res, plot, s = NULL, dist_measure = NULL) {
  attr(res, "plot") <- plot
  attr(res, "n") <- s$n
  attr(res, "sample_method") <- s$sample_method
  attr(res, "dist_measure") <- dist_measure
  class(res) <- "plot_order"
  res
}
