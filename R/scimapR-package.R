#' @section Request timeouts:
#' Native API requests have a 30-second limit per attempt. Set
#' `options(scimapR.request_timeout = 60)` to change the default in seconds;
#' the value must be positive and finite. Explicit request limits are retained.
#' Timeouts follow the existing bounded retry and partial-result error handling.
#' This is a per-attempt limit, not a time limit for an entire paginated fetch.
#'
#' @keywords internal
"_PACKAGE"

## usethis namespace: start
#' @importFrom lifecycle deprecated
#' @importFrom rlang %||% .data .env := abort warn inform caller_env
#' @importFrom tibble tibble as_tibble
## usethis namespace: end
NULL
