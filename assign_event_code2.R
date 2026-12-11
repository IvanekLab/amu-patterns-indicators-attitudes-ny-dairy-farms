# AUDIO function: assign_event_code2

assign_event_code2 <- function(df) {
  df$event <- ifelse(
    df$event == "RESP" & df$lact == 0, "Youngstock Resp",
    ifelse(df$event == "RESP" & df$lact > 0, "Cow Resp",
           ifelse(df$event == "GI" & df$lact == 0, "Youngstock GI",
                  ifelse(df$event == "GI" & df$lact > 0, "Cow GI",
                         df$event)))
  )
  return(df)
}