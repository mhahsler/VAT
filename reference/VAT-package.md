# VAT: Visual Assessment of Clustering Tendency

Visual assessment of clustering tendency using the ordered dissimilarity
matrix. Implements the visual assessment of cluster tendency (VAT) of
Bezdek and Hathaway (2002)
[doi:10.1109/IJCNN.2002.1007487](https://doi.org/10.1109/IJCNN.2002.1007487)
and its variants: iVAT using minimax path distances, scalable sVAT and
siVAT for large data sets using structure preserving sampling, VAT with
diagonal tracing to estimate the number of clusters, and cophenetic VAT.
Also provides profile plots and order plots to inspect the order created
by a seriation method. The seriation orders are created with package
seriation, Hahsler et al (2008)
[doi:10.18637/jss.v025.i03](https://doi.org/10.18637/jss.v025.i03) .

## Key functions

- Visual assessment of cluster tendency:
  [`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) and
  [`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md) (minimax
  path distances). For large data sets use the scalable versions
  [`sVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md) and
  [`siVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md) which
  use structure preserving sampling.

- Estimating the number of clusters from the ordered dissimilarity
  matrix:
  [`VATdt()`](https://michael.hahsler.net/VAT/reference/VATdt.md) and
  [`VATdt_k()`](https://michael.hahsler.net/VAT/reference/VATdt.md)
  (diagonal tracing).

- Cophenetic VAT for hierarchical clustering:
  [`copheneticVAT()`](https://michael.hahsler.net/VAT/reference/copheneticVAT.md).

- Distance transformations that make clusters easier to see:
  [`dist_path()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_cophenetic()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_gaussian_kernel()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_isolation_kernel()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_snn()`](https://michael.hahsler.net/VAT/reference/dist_transform.md)
  and
  [`dist_cor()`](https://michael.hahsler.net/VAT/reference/dist_transform.md)
  (see
  [dist_transform](https://michael.hahsler.net/VAT/reference/dist_transform.md)).
  They can be used as `dist_measure` in the plots here and in
  [`seriation::dissplot()`](https://michael.hahsler.net/seriation/reference/dissplot.html)
  and
  [`seriation::hmap_dist()`](https://michael.hahsler.net/seriation/reference/hmap.html).

- Inspecting the order:
  [`profile_plot()`](https://michael.hahsler.net/VAT/reference/profile_plot.md)
  and
  [`seriation::order_plot()`](https://michael.hahsler.net/seriation/reference/order_plot.html).

- `ggplot2` versions:
  [`ggVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`ggiVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`ggsVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md),
  [`ggsiVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md),
  [`ggcopheneticVAT()`](https://michael.hahsler.net/VAT/reference/copheneticVAT.md),
  [`ggprofile_plot()`](https://michael.hahsler.net/VAT/reference/profile_plot.md)
  and
  [`seriation::ggorder_plot()`](https://michael.hahsler.net/seriation/reference/order_plot.html).

The orders are created by seriation methods from package seriation (see
[`seriation::seriate()`](https://michael.hahsler.net/seriation/reference/seriate.html)),
most importantly the minimum spanning tree order of method `"MST"`.
Sampling methods and distance transformations are provided by seriation
(see
[seriation::sample_methods](https://michael.hahsler.net/seriation/reference/sample_methods.html)
and
[dist_transform](https://michael.hahsler.net/VAT/reference/dist_transform.md)).

**Note:** The package seriation also contains the simple functions
[`seriation::VAT()`](https://michael.hahsler.net/seriation/reference/VAT.html),
[`seriation::iVAT()`](https://michael.hahsler.net/seriation/reference/VAT.html),
[`seriation::ggVAT()`](https://michael.hahsler.net/seriation/reference/VAT.html)
and
[`seriation::ggiVAT()`](https://michael.hahsler.net/seriation/reference/VAT.html).
The functions with the same names in this package extend them with
sampling, sample weights, other distance measures, and return the order
and the used sample. Because VAT depends on seriation, the functions in
this package are found first.

## References

Bezdek, J.C. and Hathaway, R.J. (2002). VAT: A tool for visual
assessment of (cluster) tendency. *Proceedings of the 2002 International
Joint Conference on Neural Networks (IJCNN '02)*, 3:2225–2230.
[doi:10.1109/IJCNN.2002.1007487](https://doi.org/10.1109/IJCNN.2002.1007487)

Michael Hahsler, Kurt Hornik, and Christian Buchta (2008). Getting
things in order: An introduction to the R package seriation. *Journal of
Statistical Software,* 25(3):1–34.
[doi:10.18637/jss.v025.i03](https://doi.org/10.18637/jss.v025.i03)

## See also

Useful links:

- <https://github.com/mhahsler/VAT>

- <https://michael.hahsler.net/VAT/>

- Report bugs at <https://github.com/mhahsler/VAT/issues>

## Author

**Maintainer**: Michael Hahsler <mhahsler@lyle.smu.edu>
([ORCID](https://orcid.org/0000-0003-2716-1405)) \[copyright holder\]

Authors:

- Michael Hahsler <mhahsler@lyle.smu.edu>
  ([ORCID](https://orcid.org/0000-0003-2716-1405)) \[copyright holder\]
