# AUDIO function: assign_weights

assign_weights <- function(df, cow_growth, calf_growth) {
  df <- df %>%
    mutate(
      age_months = floor(as.numeric(as.Date(date, format = "%m/%d/%Y") - 
                                      as.Date(bdat, format = "%m/%d/%Y")) / 30),
      wt = ifelse(
        lact == 0,
        calf_growth$wt[match(age_months, calf_growth$age)],
        cow_growth$wt[match(lact, cow_growth$lact)]
      )
    ) %>%
    select(-age_months)
  
  return(df)
}