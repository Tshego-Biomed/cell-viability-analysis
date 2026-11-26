###########################################################################################################
# Crystal Violet Assay data inspection
CV_raw<- read_excel("01_RAW_DATA/MCB III CV Prac.xlsx",
                    sheet= "Absorbance 1_01",
                    range= "B11:M18",
                    col_names= FALSE)

colnames(CV_raw) <- as.character(1:12)

CV_raw <- CV_raw %>%
  mutate(Plate_Rows = LETTERS[1:8])

CV_long <- CV_raw %>%
  pivot_longer(
    cols = all_of(as.character(1:12)),
    names_to = "Plate_Cols",
    values_to = "Absorbance"
  ) %>%
  mutate(Plate_Cols = as.numeric(Plate_Cols)) %>%
  filter(!is.na(Absorbance))

#############################################################################################################
# Neutral Red Assay data inspection
NR_raw<- read_excel("01_RAW_DATA/ANAT3011A NR ASSAY RAW DATA.xlsx", 
                    sheet= "Sheet1",
                    range= "B3:M10",
                    col_names= FALSE) 

colnames(NR_raw) <- as.character(1:12)

NR_raw <- NR_raw %>%
  mutate(Plate_Rows = LETTERS[1:8])

NR_long <- NR_raw %>%
  pivot_longer(
    cols = all_of(as.character(1:12)),
    names_to = "Plate_Cols",
    values_to = "Absorbance"
  ) %>%
  mutate(Plate_Cols = as.numeric(Plate_Cols)) %>%
  filter(!is.na(Absorbance))
