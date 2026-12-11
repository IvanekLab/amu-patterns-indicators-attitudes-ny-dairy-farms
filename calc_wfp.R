# AUDIO function: calc_wfp

calc_wfp <- function(farms) {
  # Average weights for each group
  w <- list(
    y060     = 79.55,
    y61180   = 193.18,
    y181365  = 352.27,
    y365up   = 590.91,
    lact1    = 613.64,
    lact2    = 636.36,
    lact3    = 681.82,
    lact4    = 704.55,
    lact5up  = 727.27
  )
  
  y_groups   <- c("y060", "y61180", "y181365", "y365up")
  cow_groups <- c("lact1", "lact2", "lact3", "lact4", "lact5up")
  all_groups <- c(y_groups, cow_groups)
  
  results <- lapply(farms, function(i) {
    farm <- paste0("farm", i)
    
    n_by_group <- sapply(all_groups, function(g) {
      val <- get0(paste0(farm, "_np_bar_", g))
      if (is.null(val)) 0 else as.numeric(val)
    })
    
    n_cow        <- get0(paste0(farm, "_np_bar_cow"))
    n_youngstock <- get0(paste0(farm, "_np_bar_youngstock"))
    
    w_by_group <- unlist(w)[names(n_by_group)]
    
    wavg <- function(n, wts) {
      total <- sum(n, na.rm = TRUE)
      if (total == 0) return(NA_real_)
      sum(n * wts, na.rm = TRUE) / total
    }
    
    wfp_whole      <- wavg(n_by_group, w_by_group)
    wfp_cow        <- wavg(n_by_group[cow_groups], w_by_group[cow_groups])
    wfp_youngstock <- wavg(n_by_group[y_groups],  w_by_group[y_groups])
    
    assign(paste0(farm, "_wfp"),            wfp_whole,      envir = .GlobalEnv)
    assign(paste0(farm, "_wfp_cow"),        wfp_cow,        envir = .GlobalEnv)
    assign(paste0(farm, "_wfp_youngstock"), wfp_youngstock, envir = .GlobalEnv)
    
    data.frame(
      farm           = farm,
      wfp            = wfp_whole,
      wfp_cow        = wfp_cow,
      wfp_youngstock = wfp_youngstock,
      stringsAsFactors = FALSE
    )
  })
  
  invisible(do.call(rbind, results))
}
