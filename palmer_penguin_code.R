#Clear r memory and load in data
rm(list=ls())
penguin<-read.table('data/penguin_data.txt', sep='', header=TRUE)

#install/load tidyverse
install.packages("tidyverse")
library(ggplot2)
library(dplyr)
library(readr)

model1<- lm(body_mass_g ~ flipper_length_mm, data = penguin)
summary(model1)

ggplot(penguin, aes(x = flipper_length_mm, y = body_mass_g, colour = species))+
  geom_point()+
  scale_colour_manual(name = 'species',
                      values =c('purple', 'yellow3', 'darkred'))+
  stat_smooth(method = 'lm')

penguins_female<- subset(penguin, sex== 'female')

write_tsv(penguins_female, "results/1_penguin_female_only.txt")
