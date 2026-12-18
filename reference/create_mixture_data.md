# Create Gaussian Mixture Data with Outliers

`create_mixture_data()` creates data from a mixture of `k` spherical
Gaussian components with different sizes. The components are arranged on
a circle (`spacing` is its radius) in the first two dimensions.
Optionally, `outliers` can be added: they are drawn uniformly from the
bounding box of the component centers, expanded by
`outlier_margin * spacing`, rejecting locations closer than 4 standard
deviations to a component center. The data is useful to demonstrate the
effect of sampling (e.g.,
[`seriation::sample_mmrs()`](https://michael.hahsler.net/seriation/reference/sample_methods.html))
on small clusters and outliers.

## Usage

``` r
create_mixture_data(
  n = 1000,
  k = 3,
  size = NULL,
  sd = 1,
  spacing = 10,
  dim = 2,
  outliers = 0,
  outlier_margin = 2
)
```

## Arguments

- n:

  number of data points to create (including the outliers).

- k:

  number of Gaussian components.

- size:

  relative size (number of points) of components (length of k). If
  `NULL` then all components have the same size.

- sd:

  standard deviation of the Gaussian components. A single value or a
  value for each of the `k` components.

- spacing:

  the radius of the circle on which the centers of the components are
  placed.

- dim:

  number of dimensions of the data. The components are arranged in the
  first two dimensions.

- outliers:

  number of outliers (included in `n`).

- outlier_margin:

  how far outside the component centers outliers can occur in units of
  `spacing`.

## Value

a data.frame with the created data. The data has the attribute `"id"`
with the component each point belongs to (outliers have the id 0).

## See also

[`create_lines_data()`](https://michael.hahsler.net/VAT/reference/create_lines_data.md),
[`seriation::sample_mmrs()`](https://michael.hahsler.net/seriation/reference/sample_methods.html)

Other data:
[`create_lines_data()`](https://michael.hahsler.net/VAT/reference/create_lines_data.md)

## Author

Michael Hahsler

## Examples

``` r
set.seed(1234)

## Gaussian mixture with 3 clusters of different size
x <- create_mixture_data(1000, k = 3, size = c(10, 5, 1))
plot(x, asp = 1, col = attr(x, "id") + 1)


## add outliers (id = 0 is shown in black)
x <- create_mixture_data(1000, k = 3, size = c(10, 5, 1), outliers = 5)
plot(x, asp = 1, col = attr(x, "id") + 1)
```
