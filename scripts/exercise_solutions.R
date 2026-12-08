# EXERCISE SOLUTIONS: A medicine trial (simulated data)

library(readxl)
library(multcompView)

# Task 1
bp_data <- read_excel("exercise_data.xlsx", sheet = "ttest")
chol_data <- read_excel("exercise_data.xlsx", sheet = "anova")
head(bp_data)
head(chol_data)

# Task 2
mean(bp_data$systolic_bp)
median(bp_data$systolic_bp)
sd(bp_data$systolic_bp)

bp_data$group <- factor(bp_data$group, levels = c("Placebo", "Medicine"))
tapply(bp_data$systolic_bp, bp_data$group, mean)
tapply(bp_data$systolic_bp, bp_data$group, sd)

boxplot(systolic_bp ~ group, data = bp_data,
        xlab = "Group", ylab = "Systolic blood pressure (mmHg)",
        main = "Blood pressure by group",
        col = c("lightblue", "orange"))

# Task 3
bp_test <- t.test(systolic_bp ~ group, data = bp_data)
bp_test
# Patients who took the medicine had lower blood pressure than patients who took
# the placebo (p is about 0.001, which is below 0.05), so the difference is significant.

# Task 4
chol_data$dose <- factor(chol_data$dose, levels = c("Placebo", "Low dose", "High dose"))

boxplot(cholesterol_drop ~ dose, data = chol_data,
        xlab = "Dose", ylab = "Drop in cholesterol (mg/dL)",
        main = "Cholesterol drop by dose",
        col = c("grey70", "lightgreen", "gold"))

chol_model <- aov(cholesterol_drop ~ dose, data = chol_data)
summary(chol_model)

chol_tukey <- TukeyHSD(chol_model)
chol_tukey

chol_cld <- multcompLetters4(chol_model, chol_tukey)$dose$Letters
chol_cld

chol_means <- tapply(chol_data$cholesterol_drop, chol_data$dose, mean)
bp <- barplot(chol_means, ylim = c(0, max(chol_means) + 8),
              xlab = "Dose", ylab = "Mean drop in cholesterol (mg/dL)",
              col = "lightgreen")
text(bp, chol_means + 2, labels = chol_cld[names(chol_means)], cex = 1.5)
# All three doses have different letters, so each dose differs from the others.
# The high dose has the letter a because it has the highest mean drop.

# Bonus
hist(bp_data$systolic_bp, main = "Systolic blood pressure", xlab = "mmHg", col = "lightblue")
