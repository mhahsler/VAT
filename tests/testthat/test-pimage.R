test_that("pimage_grid() shows an optional subtitle", {
  set.seed(1234)
  x <- matrix(rnorm(40), ncol = 4)
  d <- dist(x)
  pdf(NULL)
  on.exit(dev.off())

  # no subtitle by default
  expect_null(formals(pimage_grid)$sub)

  for (key in c(TRUE, FALSE)) {
    expect_no_error(pimage_grid(x, main = "Title", sub = "Subtitle", key = key))
    expect_no_error(pimage_grid(d, main = "Title", sub = "Subtitle", key = key))
    expect_no_error(pimage_grid(d, sub = NULL, key = key))
    expect_no_error(pimage_grid(d, sub = "", key = key))
  }

  # the subtitle is drawn as text below the title
  pimage_grid(d, main = "Title", sub = "Subtitle", pop = FALSE)
  txt <- grid::grid.ls(print = FALSE, grobs = TRUE)$name
  grobs <- grid::grid.get(grid::gPath(".*"), grep = TRUE, global = TRUE)
  labels <- unlist(lapply(grobs, function(g) if (inherits(g, "text")) g$label))
  expect_true(all(c("Title", "Subtitle") %in% labels))

  # also available for the VAT plots via ...
  expect_no_error(VAT(x, sub = "Subtitle"))
})
