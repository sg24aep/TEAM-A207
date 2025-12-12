library(tidyverse)
df <- read_csv('earthquake_data_tsunami.csv')
df$tsunami_factor <- factor(df$tsunami, levels=c(0,1), labels=c('No','Yes'))
test_result <- wilcox.test(magnitude ~ tsunami_factor, data = df)
