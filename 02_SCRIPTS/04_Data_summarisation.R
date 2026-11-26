#############################################################################################################
#summarising CV data
library(tidyverse)

CV_summary<- CV_clean %>%
  group_by(Time, Treatment) %>%
  summarise(
    Mean_Abs= mean(Absorbance,na.rm=TRUE),
    SD_Abs= sd(Absorbance, na.rm= TRUE),
    N=n(),
    .groups ="drop" 
  )
print(CV_summary)

#Summarising NR data
NR_summary<- NR_clean %>%
  group_by(Time, Treatment) %>%
  summarise(
    Mean_Abs= mean(Absorbance,na.rm=TRUE),
    SD_Abs= sd(Absorbance, na.rm= TRUE),
    N=n(),
    .groups ="drop" 
  )
print(NR_summary)

