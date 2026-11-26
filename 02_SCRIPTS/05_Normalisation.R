###############################################################################################
# Normalising CV data
library(tidyverse)

controls<- CV_summary %>%
  filter(Treatment== "Media_control") %>%
  select(Time, Mean_Abs) %>%
  rename(Media_control_Abs = Mean_Abs)

CV_viability<- CV_summary %>%
  filter(Treatment != "Media_control") %>%
  left_join(controls, by = "Time") %>%
  mutate(
    viability= (Mean_Abs/ Media_control_Abs) * 100,
    viability_SD= (SD_Abs/ Media_control_Abs) * 100
  )

CV_viability_table<- CV_viability %>%
  select( Time, Treatment, viability, viability_SD, N)

print(CV_viability_table)

###############################################################################################
# Normalising NR data
controls<- NR_summary %>%
  filter(Treatment== "Media_control") %>%
  select(Time, Mean_Abs) %>%
  rename(Media_control_Abs = Mean_Abs)

NR_viability<- NR_summary %>%
  filter(Treatment != "Media_control") %>%
  left_join(controls, by = "Time") %>%
  mutate(
    viability= (Mean_Abs/ Media_control_Abs) * 100,
    viability_SD= (SD_Abs/ Media_control_Abs) * 100
  )

NR_viability_table<- NR_viability %>%
  select( Time, Treatment, viability, viability_SD, N)

print(NR_viability_table)

