
# KRR

<!-- badges: start -->
<!-- badges: end -->

The goal of KRR is to ...

## Installation

You can install the development version of KRR like so:

``` r
# FILL THIS IN! HOW CAN PEOPLE INSTALL YOUR DEV PACKAGE?
```

## Example

This is a basic example which shows you how to solve a common problem:

### 1. Generate simulation data
``` r
library(KRR)

set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
y = sin(2 * pi * X[, 1]) + 0.5 * cos(4 * pi * X[, 1]) + rnorm(n, sd = 0.1)
```

### 2. Fit the KRR model
```r
fit = krr(X, y, rho = 1, lambda = 0.0001)
```

### 3. Predict on new data
```r
X_new = matrix(seq(-1, 1, length.out = 100), ncol = 1)
y_pred = predict(fit, X_new)
```

### 4. Plot the results
```r
plot(X[, 1], y, pch = 16, col = "gray", main = "KRR Fit & Prediction", xlab = "X", ylab = "y")
lines(X_new[, 1], y_pred, col = "red", lwd = 2)
```
