# AUDIO function: assign_mL

assign_mL <- function(df) {
  df %>%
    mutate(
      unit = as.character(unit),
      mL_given = ifelse(
        unit == "ml",
        mL_given,
        mL_given * ((wt * 2.2) / 100)
      )
    )
}
