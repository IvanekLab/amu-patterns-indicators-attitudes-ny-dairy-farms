# AUDIO function: assign_protocol

assign_protocol <- function(treatment_df, protocol_df) {
  merge(treatment_df, protocol_df, by = "protocol", all.x = TRUE)
}
