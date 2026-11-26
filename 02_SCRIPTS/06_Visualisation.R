##################################################################################################################
#Visualisation of CV data
library(ggplot2)

CV_viability_plot<- ggplot(CV_viability,
                           aes(x= Treatment, y= viability, fill=Time)) +
  geom_col(position=position_dodge(0.9), width= 0.8) +
  geom_errorbar(aes(ymin= viability-viability_SD,
                    ymax= viability+viability_SD ),
                position=position_dodge(0.9),
                width= 0.2) +
  geom_hline(yintercept=100, linetype="dashed", colour= "gray50") +
  labs(
    title= "CPT effects on cell viability via Crystal Violet Assay",
    subtitle= "24hrs and 48hrs treatment with 5uM and 10uM of CPT ",
    x= "Treatment Group",
    y= "Cell Viability (% of control)",
    fill= "Treatment Duration",
    caption = paste("Bars show mean absorbance relative to the media control.",
      "Error bars show treatment-well SD scaled by the media-control mean.",
      "Well counts and replicate structure are described in the README.", sep = "\n" 
    )
    )+
  theme_classic()

print(CV_viability_plot)

ggsave( "03_OUTPUTS/figures/CV_viability_plot.png", CV_viability_plot, width=8, height=6,dpi=300)

#######################################################################################################################################################################################################
#Visualisation of NR data

NR_viability_plot<- ggplot(NR_viability,
                           aes(x= Treatment, y= viability, fill=Time)) +
  geom_col(position=position_dodge(0.9), width= 0.8) +
  geom_errorbar(aes(ymin= viability-viability_SD,
                    ymax= viability+viability_SD),
                position=position_dodge(0.9),
                width= 0.2) +
  geom_hline(yintercept=100, linetype="dashed", colour= "gray25") +
  labs(
    title= "CPT effects on cell viability via Neutral Red Assay",
    subtitle= "24hrs and 48hrs treatment with 5uM and 10uM of CPT ",
    x= "Treatment Group",
    y= "Cell Viability (% of control)",
    fill= "Treatment Duration",
    caption = paste("Bars show mean absorbance relative to the media control.",
      "Error bars show treatment-well SD scaled by the media-control mean.",
      "Well counts and replicate structure are described in the README.", sep= "\n"
    )
  ) +
  theme_classic()

print(NR_viability_plot)

ggsave( "03_OUTPUTS/figures/NR_viability_plot.png", NR_viability_plot, width=8, height=6,dpi=300)

