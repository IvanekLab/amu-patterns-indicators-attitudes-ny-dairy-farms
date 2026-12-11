# AUDIO Function: dose_indicators

dose_indicators <- function(derived_df, derived_df2, wfp, wp, np_bar){
  nDDDP <- derived_df2$mP / (derived_df2$DDDP * wfp * np_bar)
  nDDDV <- derived_df2$mP / (mean(derived_df2$ddd_v)* wp * np_bar)
  TF_UDD <- derived_df2$mP / (mean(derived_df2$udd) * wfp * np_bar)
  TF_DDD <-   derived_df2$mP / (wp * mean(derived_df2$ddd_v) * np_bar)
  nADD_kga_100_ttx <- (100 * sum(derived_df2$prep_cell)) / derived_df2$K
  nADD_kgm_100_ttx <- (100 * derived_df2$mP) / (wfp * derived_df2$ad_m * derived_df2$K)
  nDDDV_1000_at_risk <- (1000 * derived_df2$mP) / (mean(derived_df2$ddd_v) * 365 * wp * np_bar)
  nDCDP <- derived_df2$mP / (derived_df2$DCDP * wfp * np_bar)
  nDCDV <- derived_df2$mP / (mean(derived_df2$dcd_v) * wp * np_bar)
  return(list(
    nDDDP = round(nDDDP,3),
    nDDDV = round(nDDDV,3),
    TF_UDD = round(TF_UDD,3),
    TF_DDD = round(TF_DDD,3),
    nADD_kga_100_ttx = round(nADD_kga_100_ttx,2),
    nADD_kgm_100_ttx = round(nADD_kgm_100_ttx,2),
    nDDDV_1000_at_risk = round(nDDDV_1000_at_risk,2),
    nDCDP = round(nDCDP,2),
    nDCDV = round(nDDDV,2)
  ))
}
