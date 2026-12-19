#' Last day of publication
#'
#' Returns the date of the last publication under normal circumstances.
#' - BOE: From Monday to Saturday. If there is an extraordinary BOE publication on Sunday it won't report it.
#' - BORME: From Monday to Friday.
#' @return A date in character format %Y-%m-%d.
#' @inheritParams retrieve_sumario
#' @export
#' @examples
#' last_date()
#' last_date("BORME")
last_date <- function(journal = "BOE") {
  journal <- match.arg(journal, c("BOE", "BORME"))
  if (identical(journal, "BOE")) {
    last_boe()
  } else {
    last_borme()
  }
}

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

last_borme <- function() {
  today <- Sys.Date()
  if (identical(format(today, "%u", tz = "Europe/Madrid"), "7")) {
    today <- today - 2L
  } else if (identical(format(today, "%u", tz = "Europe/Madrid"), "6")) {
    today <- today - 1L
  }
  today
}
