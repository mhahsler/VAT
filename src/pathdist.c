/*
 * VAT - Visual Assessment of Clustering Tendency
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * any later version.
 */

#include <R.h>
#include <Rinternals.h>

#include "lt.h"

/* Minimax (bottleneck) path distance for a symmetric dissimilarity matrix.
 *
 * The minimax path distance between two objects is the largest edge on the
 * path between them in a minimum spanning tree. We build the MST with Prim's
 * algorithm in O(n^2). When a vertex v is added with parent p, its distance
 * to every vertex u that is already in the tree is
 * max(w(v, p), y[p, u]), since the tree path from v to u goes through p.
 * This takes O(n^2) in total instead of O(n^3) for Floyd-Warshall.
 *
 * Note: INF and NA are not checked and need to be removed in the calling R
 * function. */
SEXP pathdist_mst(SEXP R_x) {
  if (!isReal(R_x) || !isMatrix(R_x))
    error("x needs to be a numeric matrix");
  int *dimX = INTEGER(getAttrib(R_x, R_DimSymbol));
  if (dimX[0] != dimX[1])
    error("x needs to be a square matrix");
  R_xlen_t n = dimX[0], i, j, k;
  double *x = REAL(R_x);

  SEXP R_y = PROTECT(allocMatrix(REALSXP, n, n));
  double *y = REAL(R_y);
  for (i = 0; i < n * n; i++) y[i] = 0.0;

  if (n > 1) {
    R_xlen_t *ord = (R_xlen_t *) R_alloc(n, sizeof(R_xlen_t));
    R_xlen_t *parent = (R_xlen_t *) R_alloc(n, sizeof(R_xlen_t));
    double *key = (double *) R_alloc(n, sizeof(double));
    char *in_tree = (char *) R_alloc(n, sizeof(char));

    for (i = 0; i < n; i++) {
      key[i] = R_PosInf;
      parent[i] = -1;
      in_tree[i] = 0;
    }
    key[0] = 0.0;

    for (k = 0; k < n; k++) {
      /* vertex with the smallest key that is not yet in the tree */
      R_xlen_t v = -1;
      for (i = 0; i < n; i++)
        if (!in_tree[i] && (v < 0 || key[i] < key[v])) v = i;
      in_tree[v] = 1;
      ord[k] = v;

      if (k > 0) {
        R_xlen_t p = parent[v];
        double w = x[v + n * p];
        for (j = 0; j < k; j++) {
          R_xlen_t u = ord[j];
          double d = (u == p) ? w : MAX(w, y[p + n * u]);
          y[v + n * u] = d;
          y[u + n * v] = d;
        }
      }

      /* update the keys of the remaining vertices */
      for (i = 0; i < n; i++)
        if (!in_tree[i] && x[v + n * i] < key[i]) {
          key[i] = x[v + n * i];
          parent[i] = v;
        }
    }
  }

  UNPROTECT(1);
  return R_y;
}
