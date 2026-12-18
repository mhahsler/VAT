# Create the Lines Data Set

`create_lines_data()` recreates the lines data set used for
[`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) in Havens
and Bezdek (2012). It consists of three parallel, elongated clusters
(two with 40% and one with 20% of the points) that are hard to find with
centroid-based clustering but are visible in iVAT images.

## Usage

``` r
create_lines_data(n = 250)
```

## Arguments

- n:

  number of data points to create.

## Value

a data.frame with the columns `x` and `y`. The attribute `id` contains
the id of the line (1 to 3) of each point.

## Details

The same function is also available (deprecated) in package seriation.

## References

Havens, T.C. and Bezdek, J.C. (2012): An Efficient Formulation of the
Improved Visual Assessment of Cluster Tendency (iVAT) Algorithm, *IEEE
Transactions on Knowledge and Data Engineering,* **24**(5), 813–822.

## See also

[`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
[`create_mixture_data()`](https://michael.hahsler.net/VAT/reference/create_mixture_data.md)

Other data:
[`create_mixture_data()`](https://michael.hahsler.net/VAT/reference/create_mixture_data.md)

## Author

Michael Hahsler

## Examples

``` r
set.seed(1234)
x <- create_lines_data(250)
plot(x, asp = 1, col = attr(x, "id"))


iVAT(x, main = "iVAT for Lines")
```
