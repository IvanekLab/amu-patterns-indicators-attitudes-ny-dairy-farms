# AUDIO function: assign_event_code

assign_event_code <- function(df) {
  df %>%
    mutate(event = case_when(
      event %in% c("CSECT", "CSECTUN", "CSCTION") ~ "C-Section",
      event %in% c("MAST") ~ "Mastitis",
      event %in% c("INFECT","INFECTON","UNDXFVR","INFCTON","INFCTUN","CIRCLE","FEVER","SEPTIC") ~ "Infection/Fever",
      event %in% c("FEET","LAME","FOOTRIM","HOOFROT","FOOTROT","HOOFROT") ~ "Foot Health",
      event %in% c("CAFPNEU","EARINF","RESPTRY","PNEU") ~ "RESP",
      event %in% c("METR", "MET", "RP","PROLAPS","TEAR","VAGTEAR","PROLASP","TORE") ~ "Reproductive",
      event %in% c("SLMNLA", "SALMONE", "SMENELA","INDIG", "ULCER","SALMON","DIARHEA","SCOURS","BLOAT","ULCER") ~ "GI",
      event %in% c("NAVEL", "JNTILL","NAVAL") ~ "Navel/Joint Ill",
      event %in% c("DRY") ~ "Dry",
      event %in% c("SCOURS","BLOAT","ULCER") ~ "Youngstock GI",
      event %in% c("DA") ~ "DA",
      event %in% c("PINKEYE") ~ "Pinkeye",
      event %in% c("SYSMAST") ~ "Systemic Mastitis",
      event %in% c("HIRISK") ~ "VFD",
      TRUE ~ event
    ))
}