# AUDIO function: calc_dose_indicators

calc_dose_indicators <- function(treated_animals, wfp, wp, np_bar) {
  derived_df <- derived1(treated_animals)
  derived_df2 <- derived2(derived_df)
  indicators <- dose_indicators(derived_df, derived_df2, wfp, wp, np_bar)
  return(indicators)
}
