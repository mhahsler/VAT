#include <R.h>
#include <Rinternals.h>
#include <stdlib.h> // for NULL
#include <R_ext/Rdynload.h>

/* .Call calls */
extern SEXP isolation_dist(SEXP);
extern SEXP pathdist_mst(SEXP);

static const R_CallMethodDef CallEntries[] = {
    {"isolation_dist", (DL_FUNC) &isolation_dist, 1},
    {"pathdist_mst", (DL_FUNC) &pathdist_mst, 1},
    {NULL, NULL, 0}
};

void R_init_VAT(DllInfo *dll)
{
    R_registerRoutines(dll, NULL, CallEntries, NULL, NULL);
    R_useDynamicSymbols(dll, FALSE);
}
