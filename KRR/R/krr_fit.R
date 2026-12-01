
#' Fit a Kernel Ridge Regression (KRR) model
#'
#' @description This function fits a Kernel Ridge Regression model using a Gaussian kernel and estimates the coefficient vector alpha.
#'
#' @param X Numeric matrix representing the input predictor variable
#' @param y Numeric vector representing the response variable
#' @param rho Numeric value indicating the Gaussian kernel parameter (default is 1)
#' @param lambda Numeric value representing the regularization penalty parameter (default is 0.0001)
#'
#' @return A list of class "krr" containing estimated coefficients, fitted values, rho, X, and y
#' @export
#'
#' @examples
krr = function(X, y, rho = 1, lambda = 0.0001){
  n = nrow(X)
  K = matrix(0, ncol = n, nrow = n)
  for(i in 1:n)
    for(j in 1:n)
      K[i, j] = exp(- rho * sum((X[i, ] - X[j, ])^2))
  coef_hat = solve(K + diag(lambda, n), y)
  rslt = list("coefficients" = coef_hat,
              "fitted_values" = K %*% coef_hat,
              "rho" = rho,
              "X" = X,
              "y" = y)
  class(rslt) = "krr"
  return(rslt)
}
