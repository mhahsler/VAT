test_that("VAT, iVAT, ggVAT and ggiVAT accept data sets and sample", {
  set.seed(1)
  x <- matrix(rnorm(200), ncol = 2)
  d <- dist(x)

  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off())

  # dist objects, data matrix and data.frame
  expect_no_error(VAT(d))
  expect_no_error(VAT(x))
  expect_no_error(VAT(as.data.frame(x), dist_measure = "manhattan"))
  expect_no_error(iVAT(x, dist_measure = function(x) dist(x, method = "maximum")))

  # no message if nothing is sampled
  expect_no_message(VAT(x, sample = 100))
  expect_no_message(VAT(x, sample = NULL))

  # sampling
  expect_message(VAT(x, sample = 30), "random sample of 30 of 100")
  expect_message(iVAT(x, sample = 30), "random sample of 30 of 100")
  expect_message(VAT(d, sample = 30), "random sample of 30 of 100")

  # errors
  expect_error(VAT(d, sample = 1), "'sample'")
  expect_error(VAT(letters), "dist object, a data.frame or a matrix")
  expect_error(iVAT(x, dist_measure = "foo"), "should be one of")

  # ggplot versions
  skip_if_not_installed("ggplot2")
  g <- ggVAT(x)
  expect_s3_class(g, "ggplot")
  expect_equal(nlevels(g$data$row), 100L)

  expect_message(g <- ggVAT(x, sample = 30), "random sample of 30 of 100")
  expect_equal(nlevels(g$data$row), 30L)

  expect_message(g <- ggiVAT(d, sample = 25), "random sample of 25 of 100")
  expect_equal(nlevels(g$data$row), 25L)

  # same result as VAT/iVAT of the distance matrix
  set.seed(3)
  suppressMessages(g1 <- ggVAT(x, sample = 40))
  set.seed(3)
  take <- sort(sample.int(100, 40))
  expect_equal(g1$data$x, ggVAT(dist(x[take, ]), sample = NULL)$data$x)
  expect_equal(nlevels(g1$data$row), 40L)
})
