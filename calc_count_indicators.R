# AUDIO function: calc_count_indicators

calc_count_indicators <- function(treated_animals, np_bar) {
  derived_df <- derived1(treated_animals)
  indicators <- count_indicators(derived_df, np_bar)
  return(indicators)
}