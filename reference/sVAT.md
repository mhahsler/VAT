# Scalable VAT (sVAT and siVAT)

Scalable visual assessment of cluster tendency for large data sets
(sVAT; Hathaway et al, 2006) and its improved version (siVAT) that uses
minimax path distances like
[`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md).

## Usage

``` r
sVAT(
  x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  use_sample_weights = 500,
  main = "sVAT plot",
  ...
)

siVAT(
  x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  use_sample_weights = 500,
  main = "siVAT plot",
  ...
)

ggsVAT(
  x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  ...
)

ggsiVAT(
  x,
  upper_tri = TRUE,
  lower_tri = TRUE,
  sample = 1000,
  dist_measure = "euclidean",
  ...
)
```

## Arguments

- x:

  a `dist` object or a data set (a data matrix or a data.frame with
  objects as rows). For a data set, the distances between objects are
  calculated internally using `dist_measure` (after sampling, see
  `sample`). Note that only objects of class
  [dist](https://rdrr.io/r/stats/dist.html) are interpreted as
  distances. For data with mixed numeric and categorical columns,
  calculate a [dist](https://rdrr.io/r/stats/dist.html) object first
  (e.g., with
  [`cluster::daisy()`](https://rdrr.io/pkg/cluster/man/daisy.html); see
  Foss et al., 2019, for an overview of distances for mixed-type data).

- upper_tri, lower_tri:

  a logical indicating whether to show the upper or lower triangle of
  the VAT matrix.

- sample:

  the size of the maximin random sample, a vector of object indices, or
  a function that takes the data and returns the sample.

- dist_measure:

  used only if `x` is a data matrix or a data.frame. Either the name of
  a distance measure supported by
  [`stats::dist()`](https://rdrr.io/r/stats/dist.html) (`"euclidean"`,
  `"maximum"`, `"manhattan"`, `"canberra"`, `"binary"` or `"minkowski"`;
  the data needs to be numeric) or a function that takes the (sampled)
  data (matrix or data.frame, objects are rows) and returns a
  [dist](https://rdrr.io/r/stats/dist.html) object, or a
  [dist](https://rdrr.io/r/stats/dist.html) object for all rows of `x`
  (e.g., `dist_snn(x, k = 5)`). The sample is always taken from the data
  first (see `sample`) and a given
  [dist](https://rdrr.io/r/stats/dist.html) object is subsetted to the
  sample. Use a function (e.g., `function(x) dist_snn(x, k = 5)`) to
  calculate the dissimilarities only for the sample. Default is
  `"euclidean"`. See
  [`dissplot()`](https://michael.hahsler.net/seriation/reference/dissplot.html)
  for examples.

- main:

  title of the plot.

- ...:

  further arguments are passed on to
  [`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) or
  [`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md), and for
  the ggplot2 versions to
  [`ggVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) or
  [`ggiVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md).

## Value

`sVAT()` and `siVAT()` return invisibly the list described for
[`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) (with the
attribute `plot`). `ggsVAT()` and `ggsiVAT()` return a
[`ggplot2::ggplot()`](https://ggplot2.tidyverse.org/reference/ggplot.html)
object.

## Details

The full dissimilarity matrix of a large data set is too large to
calculate and to show. sVAT and siVAT therefore apply
[`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) and
[`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) to a sample
of the objects that is drawn using maximin random sampling (MMRS, see
[`seriation::sample_mmrs()`](https://michael.hahsler.net/seriation/reference/sample_methods.html)).
In contrast to a simple random sample, MMRS keeps objects from small
clusters and outliers in the sample, so that the number of clusters in
the plot is not underestimated.

A single number for `sample` is the size of an MMRS sample. A vector of
object indices or a function that creates the sample can also be used
(see [`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md)). The
sample weights are used to draw cells with a size proportional to the
number of objects they represent (see argument `use_sample_weights` and
the section on proportional cell size in
[`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md)).

## References

Hathaway, R.J., Bezdek, J.C., and Huband, J.M. (2006): Scalable visual
assessment of cluster tendency for large data sets. *Pattern
Recognition,* 39(7), 1315–1324.
[doi:10.1016/j.patcog.2006.02.011](https://doi.org/10.1016/j.patcog.2006.02.011)

## See also

Other plots:
[`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
[`VATdt()`](https://michael.hahsler.net/VAT/reference/VATdt.md),
[`copheneticVAT()`](https://michael.hahsler.net/VAT/reference/copheneticVAT.md),
[`profile_plot()`](https://michael.hahsler.net/VAT/reference/profile_plot.md)

## Author

Michael Hahsler

## Examples

``` r
set.seed(2)

## data with small clusters and outliers
x <- create_mixture_data(10000, k = 3, size = c(10, 10, 1), outliers = 10)
plot(x)


sVAT(x, sample = 50, use_sample_weights = FALSE)
#> Using a maximin random (MMRS) sample of 50 of 10000 objects. Use 'sample = NULL' to plot all objects.


## cells sized proportional to the number of objects they represent
o <- sVAT(x, sample = 50, use_sample_weights = TRUE)
#> Using a maximin random (MMRS) sample of 50 of 10000 objects. Use 'sample = NULL' to plot all objects.


## the resulting order can be visualized
order_plot(x, order = o)
#> Using a maximin random (MMRS) sample of 50 of 10000 objects. Use 'sample = NULL' to plot all objects.


siVAT(x)
#> Using a maximin random (MMRS) sample of 1000 of 10000 objects. Use 'sample = NULL' to plot all objects.
#> Sample weights are not used to speed up plotting. Use 'use_sample_weights = TRUE' to use proportional cell sizes.


## ggplot2 versions
if (require("ggplot2")) {
  ggsVAT(x, sample = 50)
}
#> Using a maximin random (MMRS) sample of 50 of 10000 objects. Use 'sample = NULL' to plot all objects.
```
