# Run without a dataset or optional packages from the repository root.
source("run.R")
source("R/gibbs.R")
stopifnot(is.function(fit_sem), is.function(fit_bsem), is.function(sample_factor),
          length(indicators) == 8L, !anyDuplicated(indicators))
for (code in indicators) {
  stopifnot(grepl(code, model_spec, fixed = TRUE),
            any(grepl(code, readLines("data/README.md", encoding = "UTF-8"), fixed = TRUE)))
}
stopifnot(inherits(try(read_study(tempfile()), silent = TRUE), "try-error"))
set.seed(42)
x <- as.data.frame(scale(matrix(rnorm(31 * 8), 31, 8)))
names(x) <- indicators
stopifnot(identical(names(check_indicators(x)), indicators))
invalid <- x
invalid$QD2 <- invalid$QD1
stopifnot(inherits(try(check_indicators(invalid), silent = TRUE), "try-error"))
draws <- sample_factor(as.matrix(x[, 1:3]), iterations = 60, warmup = 10)
stopifnot(identical(dim(draws), c(50L, 6L)), all(is.finite(draws)),
          all(draws[, c("psi1", "psi2", "psi3", "phi")] > 0))
message("Indicator checks and single-factor sampling passed.")
