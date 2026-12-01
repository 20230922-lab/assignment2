
#' Predict method for KRR model
#'
#' @description This function computes predicted values for new data points using a fitted KRR model.
#'
#' @param object A fitted model object of class "krr"
#' @param X_new Numeric matrix representing new input data points
#' @param ... Additional arguments
#'
#' @return Numeric matrix with predicted values
#' @export
#'
#' @examples
predict.krr = function(object, X_new, ...){
  X = object$X
  n = nrow(X)
  n_new = nrow(X_new)
  K_new = matrix(0, ncol = n, nrow = n_new)
  for(i in 1:n_new)
    for(j in 1:n)
      K_new[i, j] = exp(- object$rho * sum((X_new[i, ] - X[j, ])^2))
  pred_values = K_new %*% object$coefficients
  return(pred_values)
}
