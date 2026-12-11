# AUDIO function: merge_protocols

merge_protocols <- function(protocol_df, antibiotic_metadata) {
  merge(protocol_df, antibiotic_metadata, by = "drug")
}
