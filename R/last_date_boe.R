#' Last day of publication
#'
#' Returns the date of the last publication under normal circumstances.
#' - BOE: From Monday to Saturday. If there is an extraordinary BOE publication on Sunday it won't report it.
#' - BORME: From Monday to Friday.
#' @return A date in character format %Y-%m-%d.
#' @rdname last_date
#' @name last_date
#' @examples
#' last_boe()
#' last_borme()
NULL

#' @export
#' @rdname last_date
last_boe <- function() {
  today <- Sys.Date()
  time <- as.numeric(format(Sys.time(), format = "%H%I", tz = "Europe/Madrid"))
  # On Sunday there is not BOE unless there is an extraordinary publication
  # Also it is published at 730 local time so we check for it
  if (format(today, "%u", tz = "Europe/Madrid") == "7" || time < 730L) {
    today <- today - 1
  }
  today
}

#' @export
#' @rdname last_date
last_borme <- function() {
  today <- Sys.Date()
  if (identical(format(today, "%u", tz = "Europe/Madrid"), "7")) {
    today <- today - 2L
  } else if (identical(format(today, "%u", tz = "Europe/Madrid"), "6")) {
    today <- today - 1L
  }
  today
}
