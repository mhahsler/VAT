# VAT 0.1.0 (unreleased)

* First release. The package contains the visual assessment of clustering tendency tools
  that were developed in seriation: `VAT()`, `iVAT()`, `sVAT()`, `siVAT()` (with
  sampling and weights), `VATdt()`, `copheneticVAT()`, `profile_plot()` and
  their ggplot2 versions. Functions with the same name in seriation (`VAT()`, `iVAT()`,
  `ggVAT()`, `ggiVAT()`) are masked when seriation is attached before VAT.
* Dissimilarity transformations that make clusters easier to see: `dist_path()`,
  `dist_cophenetic()`, `dist_gaussian_kernel()`, `dist_isolation_kernel()`, `dist_snn()`
  and `dist_cor()`.
* `create_lines_data()` (also available in seriation) creates the lines data set.
* `create_mixture_data()` creates Gaussian mixture data with outliers.
