# R package VAT - Visual Assessment of Clustering Tendency

[![Package on
CRAN](https://www.r-pkg.org/badges/version/VAT)](https://CRAN.R-project.org/package=VAT)
[![CRAN RStudio mirror
downloads](https://cranlogs.r-pkg.org/badges/VAT)](https://CRAN.R-project.org/package=VAT)
![License](https://img.shields.io/cran/l/VAT)[![r-universe
status](https://mhahsler.r-universe.dev/badges/VAT)](https://mhahsler.r-universe.dev/VAT)

**Maintainer:** [Michael Hahsler](https://michael.hahsler.net)

## Introduction

Visual assessment of clustering tendency (VAT) reorders the
dissimilarity matrix of a data set and shows it as an image. Compact
clusters appear as dark blocks along the diagonal, so the number and the
separation of clusters can be judged without running a clustering
algorithm. This package implements VAT and its variants:

- [`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) and
  [`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) (using
  minimax path distances) with plain and ggplot2 versions.
- [`sVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md) and
  [`siVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md) for
  large data sets using structure-preserving sampling.
- [`VATdt()`](https://michael.hahsler.net/VAT/reference/VATdt.md) and
  [`VATdt_k()`](https://michael.hahsler.net/VAT/reference/VATdt.md)
  estimate the number of clusters by diagonal tracing.
- [`copheneticVAT()`](https://michael.hahsler.net/VAT/reference/copheneticVAT.md)
  shows the cophenetic distances of a hierarchical clustering.
- [`profile_plot()`](https://michael.hahsler.net/VAT/reference/profile_plot.md)
  shows the order created by a seriation method as a 1D profile
- [`order_plot()`](https://michael.hahsler.net/seriation/reference/order_plot.html)
  from **seriation** to show the order on the projected data.

The package builds on the seriation infrastructure in package
**seriation** (Hahsler et al, 2008). The functions
[`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
[`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
[`ggVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) and
[`ggiVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) in this
package extend the simple versions in **seriation** with sampling and
weights. Attach **seriation** before **VAT** so that the extended
versions are used.

Learn more in the vignettes [How to Assess Cluster Quality Using
Dissimilarity
Plots](https://michael.hahsler.net/VAT/articles/clustering.html),
[Visual Patterns in Dissimilarity
Plots](https://michael.hahsler.net/VAT/articles/visual_patterns.html)
and [Visualizing Clusters in Large Data Sets Using
Sampling](https://michael.hahsler.net/VAT/articles/sampling.html).

The following R packages use `VAT`:
[](https://CRAN.R-project.org/package=)

## Installation

## Installation

**Stable CRAN version:** Install from within R with

``` r

install.packages("VAT")
```

**Current development version:** Install from
[r-universe.](https://mhahsler.r-universe.dev/VAT)

``` r

install.packages("VAT",
    repos = c("https://mhahsler.r-universe.dev",
              "https://cloud.r-project.org/"))
```

## Usage

``` r

library("seriation")
library("VAT")

data("Wood")
d <- dist(Wood)
VAT(d)
iVAT(d)
```

## References

- Bezdek, J.C., Hathaway, R.J. (2002). VAT: a tool for visual assessment
  of (cluster) tendency. Proceedings of the 2002 International Joint
  Conference on Neural Networks. <doi:10.1109/IJCNN.2002.1007487>
- Hahsler, M., Hornik, K., Buchta, C. (2008). Getting things in order:
  an introduction to the R package seriation. Journal of Statistical
  Software, 25(3), 1-34. <doi:10.18637/jss.v025.i03>
