# AUDIO function: derived2

derived2 <- function(df) {
  summarise(df,
            K = n_distinct(id),
            Dval = n_distinct(event),
            RA = n_distinct(route),
            S = n_distinct(active_ab),
            RT = n(),
            aT = sum(c_R),
            mP = sum(mass_ab_regimen),
            mR_bar = mean(mass_ab_regimen),
            mean_dot = mean(dot),
            mean_wt = mean(wt),
            DDDP = mR_bar / (mean_dot * mean_wt),
            DCDP = mR_bar / mean_wt,
            ddd_v = mean(ddd_v, na.rm = TRUE),
            dcd_v = mean(dcd_v, na.rm = TRUE),
            ad_m = mean(ad_m, na.rm = TRUE),
            udd = mean(udd, na.rm = TRUE),
            prep_cell = sum(prep_cell, na.rm = TRUE)
  )
}

# derived2 <- function(df) {
#   summarise(df,
#             K = n_distinct(id),
#             Dval = n_distinct(event),
#             RA = n_distinct(route),
#             S = n_distinct(active_ab),
#             RT = n(),
#             aT = sum(c_R),
#             mP = sum(mass_ab_regimen),
#             mR_bar = mean(mass_ab_regimen),
#             mean_dot = mean(dot),
#             mean_wt = mean(wt),
#             DDDP = mR_bar / (mean_dot * mean_wt),
#             DCDP = mR_bar / mean_wt
#   )
# }