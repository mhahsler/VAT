test_that("plots accept sample = sample_mmrs()", {
  set.seed(1234)
  x <- matrix(rnorm(300), ncol = 2)
  d <- dist(x)
  pdf(NULL); on.exit(dev.off())

  r <- suppressMessages(VAT(x, sample = sample_mmrs(x, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(iVAT(d, sample = sample_mmrs(d, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(profile_plot(x, sample = sample_mmrs(x, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(order_plot(x, sample = sample_mmrs(x, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(order_plot(d, sample = sample_mmrs(d, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(copheneticVAT(x, sample = sample_mmrs(x, 40)))
  expect_length(r$sample, 40)
  a <- suppressMessages(dissplot(x, sample = sample_mmrs(x, 40)))
  expect_equal(attr(a$x_reordered, "Size"), 40)

  expect_message(VAT(x, sample = sample_mmrs(x, 40)), "MMRS")
  expect_message(VAT(x, sample = 40), "random sample")

  # no sampling needed
  expect_warning(expect_no_message(VAT(x, sample = sample_mmrs(x, 500))), "larger than")

  # a custom distance function is not supported
  expect_error(sample_mmrs(x, 40, dist_measure = function(x) dist(x)), "supports")

  skip_if_not_installed("ggplot2")
  expect_no_error(suppressMessages(ggVAT(x, sample = sample_mmrs(x, 40))))
  expect_no_error(suppressMessages(ggdissplot(x, sample = sample_mmrs(x, 40))))
  expect_no_error(suppressMessages(ggorder_plot(x, sample = sample_mmrs(x, 40))))
  expect_no_error(suppressMessages(ggprofile_plot(x, sample = sample_mmrs(x, 40))))
  expect_no_error(suppressMessages(ggcopheneticVAT(x, sample = sample_mmrs(x, 40))))
})
test_that("plots accept sample = sample_kmeans()", {
  set.seed(1234)
  x <- matrix(rnorm(300), ncol = 2)
  d <- dist(x)
  pdf(NULL); on.exit(dev.off())

  r <- suppressMessages(VAT(x, sample = sample_kmeans(x, 30)))
  expect_lte(length(r$sample), 30)
  expect_gt(length(r$sample), 20)
  expect_message(VAT(x, sample = sample_kmeans(x, 30)), "k-means")
  r <- suppressMessages(profile_plot(x, sample = sample_kmeans(x, 30)))
  expect_lte(length(r$sample), 30)
  r <- suppressMessages(order_plot(x, sample = sample_kmeans(x, 30)))
  expect_lte(length(r$sample), 30)
  a <- suppressMessages(dissplot(x, sample = sample_kmeans(x, 30)))
  expect_lte(attr(a$x_reordered, "Size"), 30)

  # no sampling needed
  expect_warning(expect_no_message(VAT(x, sample = sample_kmeans(x, 500))), "larger than")

  # not available for dist objects or other distance measures
  expect_error(sample_kmeans(d, 30), "data matrix")
  expect_error(sample_kmeans(x, 30, dist_measure = "manhattan"), "Euclidean")
  expect_error(sample_kmeans(x, 30, dist_measure = function(x) dist(x)), "Euclidean")
})
test_that("plots accept sample = sample_d2()", {
  set.seed(1234)
  x <- matrix(rnorm(300), ncol = 2)
  d <- dist(x)
  pdf(NULL); on.exit(dev.off())

  r <- suppressMessages(VAT(x, sample = sample_d2(x, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(iVAT(d, sample = sample_d2(d, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(profile_plot(x, sample = sample_d2(x, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(order_plot(d, sample = sample_d2(d, 40)))
  expect_length(r$sample, 40)
  r <- suppressMessages(copheneticVAT(x, sample = sample_d2(x, 40)))
  expect_length(r$sample, 40)
  a <- suppressMessages(dissplot(x, sample = sample_d2(x, 40)))
  expect_equal(attr(a$x_reordered, "Size"), 40)

  expect_message(VAT(x, sample = sample_d2(x, 40)), "D2")
  expect_warning(expect_no_message(VAT(x, sample = sample_d2(x, 500))), "larger than")
  expect_error(sample_d2(x, 40, dist_measure = function(x) dist(x)), "supports")

  skip_if_not_installed("ggplot2")
  expect_no_error(suppressMessages(ggVAT(x, sample = sample_d2(x, 40))))
  expect_no_error(suppressMessages(ggdissplot(x, sample = sample_d2(x, 40))))
})

test_that("sample can be a take vector or a function", {
  set.seed(1)
  x <- create_mixture_data(300, k = 3, size = c(10, 10, 1), outliers = 5)
  d <- dist(x)

  take <- sample_mmrs(x, 40)
  expect_message(VAT(x, sample = take), "MMRS) sample of 40 of 300")
  r <- suppressMessages(VAT(x, sample = take))
  expect_identical(r$sample, as.vector(take))
  expect_identical(attr(r$dist, "Size"), 40L)

  r <- suppressMessages(VAT(d, sample = function(x) sample_random(x, 30)))
  expect_length(r$sample, 30)
  r <- suppressMessages(VAT(x, sample = function(x) c(5, 3, 100, 7)))
  expect_identical(r$sample, c(3L, 5L, 7L, 100L))

  # function with a cluster argument
  cl <- attr(x, "id")
  fun <- function(x, cluster) sample_random(x, 30, cluster = cluster)
  a <- suppressMessages(dissplot(x, cluster = cl, sample = fun, outliers = "remove",
    options = list(plot = FALSE)))
  expect_equal(attr(a$x_reordered, "Size"), 30L)
  expect_false(any(a$labels == 0))

  # take vector refers to the objects before removal
  take <- c(which(cl == 0)[1:2], which(cl == 1)[1:5], which(cl == 2)[1:5],
    which(cl == 3)[1:5])
  a <- suppressMessages(dissplot(x, cluster = cl, sample = take,
    outliers = "remove", options = list(plot = FALSE)))
  expect_equal(attr(a$x_reordered, "Size"), 15L)

  # all objects: no sampling message
  expect_no_message(VAT(x[1:20, ], sample = 1:20))

  expect_error(VAT(x, sample = c(1, 1, 2)), "indices")
  expect_error(VAT(x, sample = c(1, 2, 1000)), "indices")
  expect_error(VAT(x, sample = function(x) 1), "indices")
  expect_error(order_plot(x, "MST", sample = c(0, 2)), "indices")

  # other plot functions
  expect_length(suppressMessages(profile_values(x, sample = function(x) sample_d2(x, 20))), 20)
})

test_that("sample_* results have the attribute sample_method", {
  set.seed(1)
  x <- matrix(rnorm(400), ncol = 2)
  expect_identical(attr(sample_random(x, 20), "sample_method"), "random")
  expect_identical(attr(sample_mmrs(x, 20), "sample_method"), "mmrs")
  expect_identical(attr(sample_kmeans(x, 20), "sample_method"), "kmeans")
  expect_identical(attr(sample_d2(x, 20), "sample_method"), "d2")
  # also if all objects are returned
  expect_warning(expect_identical(attr(sample_mmrs(x, 500), "sample_method"), "mmrs"), "larger than")

  # used in the message of the plots
  expect_message(VAT(x, sample = sample_mmrs(x, 20)), "maximin random \\(MMRS\\) sample of 20 of 200")
  expect_message(VAT(x, sample = sample_d2(x, 20)), "D2 sample of 20 of 200")
  expect_message(VAT(x, sample = sample_random(x, 20)), "random sample of 20 of 200")
  expect_message(VAT(x, sample = function(x) sample_kmeans(x, 20)),
    "k-means representative sample of 20 of 200")
  # no attribute
  expect_message(VAT(x, sample = 1:20), "user-defined sample of 20 of 200")
  # the attribute is not returned in the sample element
  r <- suppressMessages(VAT(x, sample = sample_mmrs(x, 20)))
  expect_null(attributes(r$sample))
})

test_that("VAT and dissplot use the weights of the sample", {
  set.seed(1)
  x <- create_mixture_data(500, k = 3, size = c(10, 5, 1), outliers = 5)
  cl <- attr(x, "id")
  pdf(NULL); on.exit(dev.off())

  # random sample: equal weights, no weighted plot
  r <- suppressMessages(VAT(x, sample = 50))
  expect_null(r$weight)

  # k-means and MMRS samples have weights that add up to n
  take <- sample_kmeans(x, 50)
  r <- suppressMessages(VAT(x, sample = take))
  expect_equal(r$weight, attr(take, "weight"))
  expect_equal(sum(r$weight), 500)
  r <- suppressMessages(iVAT(x, sample = function(x) sample_mmrs(x, 50)))
  expect_equal(sum(r$weight), 500)
  r <- suppressMessages(sVAT(x, sample = 50))
  expect_equal(sum(r$weight), 500)
  r <- suppressMessages(siVAT(dist(x), sample = 50))
  expect_equal(sum(r$weight), 500)

  # user can switch it off or give weights
  r <- suppressMessages(VAT(x, sample = take, weight = NULL))
  expect_equal(r$weight, attr(take, "weight")) # still reported
  expect_no_error(suppressMessages(VAT(x, sample = take, weight = NULL)))
  expect_no_error(suppressMessages(VAT(x, sample = 50, weight = rep(1:2, 25))))

  # the weighted image has the total weight as scale
  usr <- function(...) image_usr(suppressMessages(VAT(..., key = FALSE)))
  expect_equal(usr(x, sample = take)[1:2], c(0, 500))
  expect_equal(usr(x, sample = take, weight = NULL)[1:2], c(.5, 50.5))

  # dissplot: stratified sampling gives weights
  a <- suppressMessages(dissplot(x, cluster = ifelse(cl == 0, 4L, cl), sample = 50,
    options = list(plot = FALSE)))
  expect_equal(sum(a$weight), 500)
  expect_length(a$weight, 50)
  a0 <- suppressMessages(dissplot(x, sample = 50, options = list(plot = FALSE)))
  expect_null(a0$weight)

  # plotting with weights (reverse columns, axes, no weights)
  cl4 <- ifelse(cl == 0, 4L, cl)
  for (opt in list(list(), list(reverse_columns = TRUE),
    list(use_sample_weights = FALSE), list(axes = "y"), list(axes = "both")))
    expect_no_error(suppressMessages(dissplot(x, cluster = cl4, sample = 50, options = opt)))

  # the plot area has the total weight as scale and weights follow the order
  usr <- image_usr(suppressMessages(a <- dissplot(x, cluster = cl4, sample = 50,
    options = list(key = FALSE))))
  expect_equal(usr[1:2], c(0, 500))
  usr <- image_usr(suppressMessages(dissplot(x, cluster = cl4, sample = 50,
    use_sample_weights = FALSE, options = list(key = FALSE))))
  expect_equal(usr[1:2], c(.5, 50.5))
  w_take <- attr(sample_random(x, 50, cluster = cl4), "weight")
  expect_equal(sort(a$weight), sort(w_take))
  # weights of the objects in a cluster are the same
  for (l in unique(a$labels))
    expect_length(unique(a$weight[a$labels == l]), 1)
})

test_that("plots accept a function that creates the sample", {
  set.seed(1)
  x <- create_mixture_data(300, k = 3, sd = .5)
  cl <- attr(x, "id")

  pdf(NULL)
  on.exit(dev.off())
  r <- VAT(x, sample = \(x) sample_mmrs(x, size = 30))
  expect_length(r$sample, 30)
  r <- order_plot(x, sample = \(x) sample_kmeans(x, size = 30))
  expect_length(r$sample, 30)
  r <- sVAT(x, sample = 30)
  expect_length(r$sample, 30)

  # a number is stratified by the cluster given to dissplot
  a <- suppressMessages(dissplot(x, cluster = cl, sample = 30))
  expect_equal(sum(table(a$labels)), 30)
  expect_equal(length(table(a$labels)), 3)

  # sampling functions need x (no lazy sampling)
  expect_error(sample_mmrs(size = 30))

  # messages and no sampling
  expect_message(VAT(x, sample = 40), "random sample of 40 of 300")
  expect_message(VAT(x, sample = \(x) sample_d2(x, 40)), "D2 sample")
  expect_message(VAT(x, sample = c(1, 5, 9, 40)), "user-defined sample")
  expect_no_message(VAT(x, sample = NULL))
  expect_error(VAT(x, sample = c(1, 1, 2)), "different object indices")
  expect_error(VAT(x, sample = c(1, 400)), "between 1 and 300")
})

test_that("weights are only used for images with up to use_sample_weights objects", {
  set.seed(1)
  x <- create_mixture_data(1500, k = 3, size = c(10, 10, 1), outliers = 10)
  pdf(NULL); on.exit(dev.off())

  # evaluate expr and return its value and the messages about the weights
  run <- function(expr) {
    msg <- character()
    r <- withCallingHandlers(expr, message = function(m) {
      if (grepl("Sample weights are not used", conditionMessage(m)))
        msg <<- c(msg, conditionMessage(m))
      invokeRestart("muffleMessage")
    })
    list(r = r, msg = msg)
  }

  # up to 500 objects: weighted (no message)
  o <- run(VAT(x, sample = \(x) sample_mmrs(x, 100)))
  expect_length(o$msg, 0)
  expect_false(is.null(o$r$weight))

  # more than 500: unweighted with a message
  o <- run(VAT(x, sample = \(x) sample_mmrs(x, 600)))
  expect_length(o$msg, 1)
  expect_null(o$r$weight)

  # TRUE always uses weights, a larger number moves the limit
  o <- run(VAT(x, sample = \(x) sample_mmrs(x, 600), use_sample_weights = TRUE))
  expect_length(o$msg, 0)
  expect_false(is.null(o$r$weight))
  o <- run(VAT(x, sample = \(x) sample_mmrs(x, 600), use_sample_weights = 1000))
  expect_length(o$msg, 0)
  expect_false(is.null(o$r$weight))
  o <- run(VAT(x, sample = \(x) sample_mmrs(x, 100), use_sample_weights = FALSE))
  expect_length(o$msg, 0)
  expect_null(o$r$weight)

  # no weights (all objects) gives no message
  expect_length(run(VAT(x[1:200, ], sample = NULL))$msg, 0)

  expect_error(VAT(x, use_sample_weights = "yes"), "use_sample_weights")

  # iVAT(), copheneticVAT() and dissplot() use the same rule
  expect_length(run(iVAT(x, sample = \(x) sample_mmrs(x, 600)))$msg, 1)
  expect_length(run(copheneticVAT(x, sample = \(x) sample_mmrs(x, 600)))$msg, 1)
  expect_length(run(dissplot(x, sample = \(x) sample_mmrs(x, 600)))$msg, 1)
})
