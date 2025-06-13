library(tidyverse)
library(ggplot2)
library(lme4)
library(lmerTest)
library(performance)
library(ggpubr)

data <- read_csv("./data_for_github.csv")

## Time of day ====================

### Score ############

Score_time_lmer <- lmer(Score ~ TimeOfDay + (1|NestID_Let) + (1|Date), data=data)
anova(Score_time_lmer, type=2)

car::vif(Score_time_lmer)
performance::check_homogeneity(Score_time_lmer, method="auto")
performance::check_model(Score_time_lmer,check=c("normality", "qq"))

### Latency to calm ############

Latency_time_lmer <- lmer(Latency ~ TimeOfDay  + (1|NestID_Let) + (1|Date), data=data)
anova(Latency_time_lmer, type=2)

car::vif(Latency_time_lmer)
performance::check_homogeneity(Latency_time_lmer, method="auto")
performance::check_model(Latency_time_lmer,check=c("normality", "qq"))

## Mate presence ====================

### Score ############

Score_mate_lmer <- lmer(Score ~ MatePresent + (1|Date), data=data)
anova(Score_mate_lmer, type=2)

car::vif(Score_mate_lmer)
performance::check_homogeneity(Score_mate_lmer, method="auto")
performance::check_model(Score_mate_lmer,check=c("normality", "qq"))

### Latency to calm ############

Latency_mate_lmer <- lmer(Latency ~ MatePresent + (1|Date), data=data)
anova(Latency_mate_lmer, type=2)

car::vif(Latency_mate_lmer)
performance::check_homogeneity(Latency_mate_lmer, method="auto")
performance::check_model(Latency_mate_lmer,check=c("normality", "qq"))

### Off nest ########

chisq.test(data$OffNest, data$MatePresent)







