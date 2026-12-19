library(BOE)
check_suggested <- requireNamespace("testthat", quietly = TRUE) &&
  requireNamespace("vcr", quietly = TRUE)

if (check_suggested) {
  library(testthat)
  test_check("BOE")
}
