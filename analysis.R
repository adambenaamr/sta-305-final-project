# NOTE: deep analysis of which times of year are peak for coffee sales
# and what is the most popular coffee for those times
library(dplyr)
library(tidyr)

glimpse(coffee)

# One-Way ANOVA
ANOVA <- aov(money ~ Month_name, data = coffee)

summary(ANOVA)

# Two-Way ANOVA

# Chi-Square test
chi_table_data <- table(coffee$Month_name, coffee$coffee_name)

chisq.test(chi_table_data)
