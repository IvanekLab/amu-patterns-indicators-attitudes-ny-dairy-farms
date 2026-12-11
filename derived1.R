# AUDIO function: derived1

derived1 <- function(df) {
  df %>%
    mutate(
      int = times_given_per_day,
      dot = days_given,
      c_R = int * dot,
      mass_ab_administration = mL_given * concentration,
      mass_ab_regimen = mass_ab_administration * c_R,
      udd = mass_ab_regimen / (wt * c_R),
      ADDi = ((mass_ab_administration / wt)/adjF),
      prep_cell = mass_ab_regimen / (wt * ADDi),
    ) %>%
    return(df)
}