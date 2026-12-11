# AUDIO function: mass_indicators

mass_indicators <- function(derived_df, derived_df2, wfp, np_bar){
  mg_TAB <- derived_df2$mP / (wfp * np_bar)
  mg_100_at_risk <- (derived_df2$mP / np_bar) * 100
  
  return(list(
    mg_TAB = round(mg_TAB,2),
    mg_100_at_risk = round(mg_100_at_risk,0)
  ))
}