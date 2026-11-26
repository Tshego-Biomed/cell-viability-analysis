###############################################################################
# Cleaning Crystal Violet assay data
library(tidyverse)

CV_clean<- CV_long %>% 
  mutate(
    Time= case_when(
      Plate_Cols<= 6 ~ "24hrs", 
      Plate_Cols>= 7 ~ "48hrs",
      TRUE~ "Other"
    )
  )

CV_clean<- CV_clean %>% 
  mutate(
    Treatment= case_when(
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(1,2) ~ "Media_control",
      Plate_Rows %in% c("E", "F") & Plate_Cols %in% c(1,2) ~ "Media_control",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(3,4) ~ "DMSO_0.005pct",
      Plate_Rows %in% c("E","F") &  Plate_Cols %in% c(3,4) ~ "DMSO_0.01pct",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(5,6) ~ "5uM_CPT",
      Plate_Rows %in% c("E", "F") & Plate_Cols %in% c(5,6) ~ "10uM_CPT",
      
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(7,8) ~ "Media_control",
      Plate_Rows %in% c("E", "F") & Plate_Cols %in% c(7,8) ~ "Media_control",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(9,10) ~ "DMSO_0.005pct",
      Plate_Rows %in% c("E","F") &  Plate_Cols %in% c(9,10) ~ "DMSO_0.01pct",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(11,12) ~ "5uM_CPT",
      Plate_Rows %in% c("E", "F") & Plate_Cols %in% c(11,12) ~ "10uM_CPT",
      TRUE ~"Unknown"
      
    )
  ) %>%
  filter(Treatment!= "Unknown") 

sample_size <- CV_clean %>%
  group_by(Time, Treatment) %>%
  summarise(N = n(), .groups = "drop")  
print(sample_size)
###########################################################################################################
#Cleaning neutral red assay data
NR_clean<- NR_long %>% 
  mutate( Time= case_when(
    Plate_Cols <= 6 ~ "24hrs",
    Plate_Cols >= 7 ~ "48hrs",
    TRUE ~ "Other"
  )
)
NR_clean<- NR_clean %>%
  mutate(
    Treatment = case_when(
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(1,2) ~ "Media_control",
      Plate_Rows %in% c("F", "G") & Plate_Cols %in% c(1,2) ~ "Media_control",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(3,4) ~ "DMSO_0.005pct",
      Plate_Rows %in% c("F","G") &  Plate_Cols %in% c(3,4) ~ "DMSO_0.01pct",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(5,6) ~ "5uM_CPT",
      Plate_Rows %in% c("F", "G") & Plate_Cols %in% c(5,6) ~ "10uM_CPT",
      
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(7,8) ~ "Media_control",
      Plate_Rows %in% c("F", "G") & Plate_Cols %in% c(7,8) ~ "Media_control",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(9,10) ~ "DMSO_0.005pct",
      Plate_Rows %in% c("F","G") &  Plate_Cols %in% c(9,10) ~ "DMSO_0.01pct",
      Plate_Rows %in% c("B", "C") & Plate_Cols %in% c(11,12) ~ "5uM_CPT",
      Plate_Rows %in% c("F", "G") & Plate_Cols %in% c(11,12) ~ "10uM_CPT",
      TRUE ~"Unknown"  
    )
  ) %>%
  filter(Treatment!= "Unknown") 


sample_size <- NR_clean %>%
  group_by(Time, Treatment) %>%
  summarise(N = n(), .groups = "drop")  
print(sample_size)


