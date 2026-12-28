# Bayesian SEM for minimum wages and high-tech employment

How does minimum wage policy relate to high-tech employment across Chinese provinces? A structural equation model separates the direct association from two paths through innovation investment and workforce skills.

```mermaid
flowchart LR
    P[Minimum wage policy] --> I[Innovation investment]
    P --> S[Workforce skills]
    I --> E[High-tech employment]
    S --> E
    P --> E
```

[The model](R/model.R) uses two indicators per factor and fixes the first loading to one. Maximum likelihood and Bayesian estimation share the same five structural paths.

## Try the Gibbs sampler

[This example](R/gibbs.R) uses a single latent factor with three indicators. Run it in base R from the repository root to inspect the posterior means of the free loadings and variances.

```r
source("R/gibbs.R")
set.seed(42)
f <- rnorm(100)
y <- outer(f, c(1, 0.8, 0.5)) + matrix(rnorm(300, sd = 0.4), 100, 3)
draws <- sample_factor(scale(y, scale = FALSE))
round(colMeans(draws), 3)
```

## Fit the provincial model

Prepare [eight standardized indicators](data/README.md) for 31 provincial-level regions in 2016. Save one row per region in `data/study.csv` or `data/study.xlsx`.

```r
install.packages(c("lavaan", "blavaan", "readxl"))
```

```sh
Rscript run.R check data/study.csv
Rscript run.R sem data/study.csv
Rscript run.R bsem data/study.csv
```

| Estimator | Settings | Where to look |
| --- | --- | --- |
| Maximum likelihood | `lavaan` with a mean structure | `results/sem/paths.csv` for path estimates and intervals |
| Bayesian | `blavaan` with four Stan chains, each with 2,000 warm-up iterations and 5,000 retained draws | `results/bsem/summary.txt` for posterior intervals and `diagnostics.txt` for R-hat and effective sample size |

Free loadings and regression coefficients have normal priors with mean 0 and standard deviation 10. Variances have gamma priors with shape 1 and rate 0.5. The Bayesian run records the priors in `results/bsem/priors.txt`.
