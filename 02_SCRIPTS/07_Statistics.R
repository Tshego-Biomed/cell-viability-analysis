####################################################################################################################
#Statistics of CV data
# Exploratory statistical learning exercise using technical replicate wells.
# Wells are not independent experimental replicates. These tests do not establish effects across independent experiments.
library(rstatix)

run_viability_test <- function(data, time_pnt, treatment1, treatment2) {
  
  comparison <- data %>%
    filter(
      Time == time_pnt,
      Treatment %in% c(treatment1, treatment2)
    ) %>%
    mutate(
      Treatment = factor(
        Treatment,
        levels = c(treatment2, treatment1)
      )
    )
  
  t_test_results <- t.test(
    Absorbance ~ Treatment,
    data = comparison
  )
  
  d_results <- rstatix::cohens_d(
    Absorbance ~ Treatment,
    data = comparison
  )
  
  return(list(
    comparison = paste(treatment2, "vs", treatment1),
    time = time_pnt,
    p_value = t_test_results$p.value,
    effect_size = d_results$effsize,
    magnitude = d_results$magnitude
  ))
}

test_results<- list()
test_results[[1]]<- run_viability_test(CV_clean, "24hrs", "Media_control", "5uM_CPT")
test_results[[2]]<- run_viability_test(CV_clean, "24hrs", "DMSO_0.005pct","5uM_CPT") 
test_results[[3]]<- run_viability_test(CV_clean,"24hrs", "Media_control", "10uM_CPT")
test_results[[4]]<- run_viability_test(CV_clean, "24hrs", "DMSO_0.01pct", "10uM_CPT") 

test_results[[5]]<- run_viability_test(CV_clean, "48hrs","Media_control", "5uM_CPT")
test_results[[6]]<- run_viability_test(CV_clean, "48hrs", "DMSO_0.005pct", "5uM_CPT")
test_results[[7]]<- run_viability_test(CV_clean, "48hrs", "Media_control", "10uM_CPT") 
test_results[[8]]<- run_viability_test(CV_clean, "48hrs", "DMSO_0.01pct", "10uM_CPT")

CV_stats_table<- data.frame()

for (results in test_results){
  CV_stats_table<- bind_rows(CV_stats_table, data.frame(
    comparison= results$comparison,
    Time= results$time,
    p_value= results$p_value,
    significance= case_when(
      results$p_value < 0.001 ~ "p_value < 0.001",
      results$p_value < 0.01 ~ "p_value < 0.01",
      results$p_value < 0.05 ~ "p_value < 0.05",
      TRUE ~ "ns"
    ),
    effect_size_d= round(results$effect_size,2),
    magnitude= results$magnitude
  ))
}
print(CV_stats_table) 


write_csv(CV_stats_table,"03_OUTPUTS/tables/CV_stats_table.csv")

####################################################################################################################
#Statistics of NR data
library(rstatix)

run_viability_test <- function(data, time_pnt, treatment1, treatment2) {
  
  comparison <- data %>%
    filter(
      Time == time_pnt,
      Treatment %in% c(treatment1, treatment2)
    ) %>%
    mutate(
      Treatment = factor(
        Treatment,
        levels = c(treatment2, treatment1)
      )
    )
  
  t_test_results <- t.test(
    Absorbance ~ Treatment,
    data = comparison
  )
  
  d_results <- rstatix::cohens_d(
    Absorbance ~ Treatment,
    data = comparison
  )
  
  return(list(
    comparison = paste(treatment2, "vs", treatment1),
    time = time_pnt,
    p_value = t_test_results$p.value,
    effect_size = d_results$effsize,
    magnitude = d_results$magnitude
  ))
}

test_results<- list()
test_results[[1]]<- run_viability_test(NR_clean, "24hrs", "Media_control", "5uM_CPT")
test_results[[2]]<- run_viability_test(NR_clean, "24hrs", "DMSO_0.005pct","5uM_CPT") 
test_results[[3]]<- run_viability_test(NR_clean,"24hrs", "Media_control", "10uM_CPT")
test_results[[4]]<- run_viability_test(NR_clean, "24hrs", "DMSO_0.01pct", "10uM_CPT") 

test_results[[5]]<- run_viability_test(NR_clean, "48hrs","Media_control", "5uM_CPT")
test_results[[6]]<- run_viability_test(NR_clean, "48hrs", "DMSO_0.005pct", "5uM_CPT")
test_results[[7]]<- run_viability_test(NR_clean, "48hrs", "Media_control", "10uM_CPT") 
test_results[[8]]<- run_viability_test(NR_clean, "48hrs", "DMSO_0.01pct", "10uM_CPT")

NR_stats_table<- data.frame()

for (results in test_results){
  NR_stats_table<- bind_rows(NR_stats_table, data.frame(
    comparison= results$comparison,
    Time= results$time,
    p_value= results$p_value,
    significance= case_when(
      results$p_value < 0.001 ~ "p_value < 0.001",
      results$p_value < 0.01 ~ "p_value < 0.01",
      results$p_value < 0.05 ~ "p_value < 0.05",
      TRUE ~ "ns"
    ),
    effect_size_d= round(results$effect_size,2),
    magnitude= results$magnitude
  ))
}
print(NR_stats_table) 

write_csv(NR_stats_table,"03_OUTPUTS/tables/NR_stats_table.csv")

