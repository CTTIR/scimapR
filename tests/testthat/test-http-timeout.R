test_that("native requests stop when the configured deadline expires", {
  skip_if_not_installed("webfakes")
  app <- webfakes::new_app()
  app$get("/fast", function(req, res) res$send("ok"))
  app$get("/slow", function(req, res) {
    Sys.sleep(0.3)
    res$send("ok")
  })
  server <- webfakes::local_app_process(app)
  req <- httr2::request(server$url("/fast"))
  expect_equal(httr2::resp_status(.sm_http_perform(req, "Fixture",
                                                  max_tries = 1L)), 200L)
  withr::local_options(scimapR.request_timeout = 0.05)
  err <- expect_error(.sm_http_perform(
    httr2::request(server$url("/slow")), "Fixture", max_tries = 1L
  ), class = "scimapR_network_error")
  if (inherits(err, "error")) {
    expect_s3_class(err, "scimapR_request_failed")
    expect_match(conditionMessage(err$parent), "timeout|timed out",
                 ignore.case = TRUE)
  }
})

test_that("an explicit request deadline is preserved", {
  skip_if_not_installed("webfakes")
  app <- webfakes::new_app()
  app$get("/slow", function(req, res) {
    Sys.sleep(0.3)
    res$send("ok")
  })
  server <- webfakes::local_app_process(app)
  withr::local_options(scimapR.request_timeout = 0.05)
  req <- httr2::request(server$url("/slow")) |> httr2::req_timeout(2)
  expect_equal(httr2::resp_status(.sm_http_perform(req, "Fixture",
                                                  max_tries = 1L)), 200L)
})

test_that("invalid default deadlines fail before making a request", {
  calls <- 0L
  local_mocked_bindings(req_perform = function(...) {
    calls <<- calls + 1L
    stop("A request should not be made")
  }, .package = "httr2")
  req <- httr2::request("https://example.org")
  for (value in list(0, -1, NA_real_, Inf, "2", c(1, 2), 1 + 1i)) {
    withr::with_options(list(scimapR.request_timeout = value), {
      expect_error(.sm_http_perform(req, "Fixture"),
                   class = "scimapR_invalid_timeout")
      expect_error(.sm_http_read(req, "Fixture"),
                   class = "scimapR_invalid_timeout")
    })
  }
  expect_identical(calls, 0L)
})
