# Changelog

## VAT 0.1.0 (unreleased)

- First release. The package contains the visual assessment of
  clustering tendency tools that were developed in seriation:
  [`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`sVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md),
  [`siVAT()`](https://michael.hahsler.net/VAT/reference/sVAT.md) (with
  sampling and weights),
  [`VATdt()`](https://michael.hahsler.net/VAT/reference/VATdt.md),
  [`copheneticVAT()`](https://michael.hahsler.net/VAT/reference/copheneticVAT.md),
  [`profile_plot()`](https://michael.hahsler.net/VAT/reference/profile_plot.md)
  and their ggplot2 versions. Functions with the same name in seriation
  ([`VAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`iVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`ggVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md),
  [`ggiVAT()`](https://michael.hahsler.net/VAT/reference/VAT.md)) are
  masked when seriation is attached before VAT.
- Dissimilarity transformations that make clusters easier to see:
  [`dist_path()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_cophenetic()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_gaussian_kernel()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_isolation_kernel()`](https://michael.hahsler.net/VAT/reference/dist_transform.md),
  [`dist_snn()`](https://michael.hahsler.net/VAT/reference/dist_transform.md)
  and
  [`dist_cor()`](https://michael.hahsler.net/VAT/reference/dist_transform.md).
- [`create_lines_data()`](https://michael.hahsler.net/VAT/reference/create_lines_data.md)
  (also available in seriation) creates the lines data set.
- [`create_mixture_data()`](https://michael.hahsler.net/VAT/reference/create_mixture_data.md)
  creates Gaussian mixture data with outliers.
