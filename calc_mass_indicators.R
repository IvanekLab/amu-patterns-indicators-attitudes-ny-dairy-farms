# AUDIO function: calc_mass_indicators

calc_mass_indicators <- function(treated_animals, wfp, np_bar) {
  derived_df <- derived1(treated_animals)
  derived_df2 <- derived2(derived_df)
  indicators <- mass_indicators(derived_df, derived_df2, wfp, np_bar)
  return(indicators)
}