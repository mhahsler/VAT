test_that("create_lines_data() creates three lines", {
  set.seed(1234)
  x <- create_lines_data(250)
  expect_s3_class(x, "data.frame")
  expect_equal(dim(x), c(250L, 2L))
  expect_equal(as.vector(table(attr(x, "id"))), c(100L, 50L, 100L))
  expect_equal(rownames(x), as.character(1:250))

  set.seed(1)
  a <- create_lines_data(50)
  set.seed(1)
  expect_identical(a, create_lines_data(50))
})
