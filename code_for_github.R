library(tidyverse)
library(ggplot2)
library(lme4)
library(lmerTest)
library(performance)
library(ggpubr)
library(car)
library(MASS)
library(brant)

data <- read_csv("./data_for_github.csv")

## Time of day ====================

### Score ############

data$Score <- ordered(data$Score,
                                  levels = c("0", "1", "2","3","4","5","6","7","8"))

data <- data %>% droplevels()

Score_TOD_MP_clmm <- clmm(Score ~ TimeOfDay + MatePresent + (1|Date) + (1|NestID_Let), data=data)

summary(Score_TOD_MP_clmm)
Anova(Score_TOD_MP_clmm)
confint(Score_TOD_MP_clmm)

## run linear model for VIF check
Score_TOD_MP_lmer <- lmer(as.numeric(Score) ~ TimeOfDay + MatePresent + (1|Date) + (1|NestID_Let), data=data)
car::vif(Score_TOD_MP_lmer)

## check ordinal model assumptions
## count number of observations for each Score

data %>% group_by(Score) %>% count()

## Test ordinal model assumptions -- can only use data with Score > 3 because only 1 observation with score 2 and 3

data_Score_greater_3 <- data %>% filter(., Score > 3) %>% droplevels()

## can't include random effects in this model
Score_TOD_MP_clmm_check <- MASS::polr(Score ~ TimeOfDay + MatePresent, data=data_Score_greater_3)

brant::brant(Score_TOD_MP_clmm_check)


### Latency to calm ############

Latency_TOD_MP_lmer <- lmer(Latency ~ TimeOfDay + MatePresent+ (1|NestID_Let) + (1|Date), data=data)
anova(Latency_time_lmer, type=2)

summary(Latency_TOD_MP_lmer)
confint(Latency_TOD_MP_lmer)

Anova(Latency_TOD_MP_lmer, test.statistic="F")

car::vif(Latency_TOD_MP_lmer)

Latency_check_plot <- performance::check_model(Latency_TOD_MP_lmer, panel=TRUE, check=c("qq","pp_check", "vif"))
Latency_check_plot

### Off nest ########

data$OffNest <- case_when(
  data$OffNest == "Y" ~ 1,
  data$OffNest == "N" ~ 0,
  TRUE ~ NA_real_
)

m_off_nest <- glmer(OffNest ~ MatePresent + (1|NestID_Let) + (1|Date)
                    , data=data, family="binomial")

summary(m_off_nest)
confint(m_off_nest, method = "Wald")

### MatePresent ~ NestID ########

chisq.test(data$NestID_Let, cleaned_data_new$MatePresent)
