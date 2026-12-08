# EXERCISE: A medicine trial (simulated data)
# Data file: exercise_data.xlsx
#   sheet "ttest": group (Placebo or Medicine), systolic_bp (systolic blood pressure, mmHg)
#   sheet "anova": dose (Placebo, Low dose or High dose), cholesterol_drop (drop in cholesterol, mg/dL)
# A placebo is a pill with no active medicine. These are simulated data, not real patients.
# Lower blood pressure is better. A bigger cholesterol drop is better.

library(readxl)
library(multcompView)

# Task 1. Read both sheets and look at the first rows
bp_data <- read_excel("exercise_data.xlsx", sheet = "ttest")
chol_data <- read_excel("exercise_data.xlsx", sheet = "anova")
head(bp_data)
head(chol_data)

# Task 2. Descriptive statistics
# a) Find the mean, median and sd of systolic_bp for all patients.
# b) Find the mean and sd of systolic_bp for each group (use tapply).
# c) Make a boxplot of systolic_bp by group.


# Task 3. t-test
# Does the medicine change blood pressure? Run t.test and write your conclusion
# in a comment. Include the p-value.


# Task 4. One-way ANOVA
# Does the dose change the drop in cholesterol?
# a) Make the dose column a factor with levels in this order:
#    "Placebo", "Low dose", "High dose"
# b) Make a boxplot of cholesterol_drop by dose.
# c) Fit the model with aov() and print summary().
# d) Run TukeyHSD() and find the compact letters with multcompLetters4().
# e) Make a bar plot of the group means with the letters on top.


# Bonus. Make a histogram of systolic_bp. Is the shape roughly symmetric?
