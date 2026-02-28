# Install if not installed
install.packages(c("tidyverse", "caret", "corrplot", "GGally"))

# Load libraries
library(tidyverse)
library(caret)
library(corrplot)
library(GGally)

data <- read.csv("C:/Users/advai/Documents/My Tableau Repository/Datasources/StudentsPerformance.csv")

# View structure
str(data)

# View first rows
head(data)

# Summary statistics
summary(data)

colSums(is.na(data))
data <- na.omit(data)
data <- data %>%
  mutate(across(where(is.character), as.factor))
num_cols <- sapply(data, is.numeric)

data[num_cols] <- scale(data[num_cols])

cor_matrix <- cor(data[, num_cols])
corrplot(cor_matrix, method = "color", tl.cex = 0.8)

GGally::ggpairs(data[, num_cols])
data[[1]] <- as.numeric(data[[1]])
ggplot(data, aes(x = data[[1]])) +
  geom_histogram(fill = "blue", bins = 30) +
  theme_minimal()

ggplot(data, aes(x = "", y = data[[1]])) +
  geom_boxplot(fill = "orange") +
  theme_minimal()

ggplot(data, aes(x = data[[1]], y = data[[2]])) +
  geom_point(color = "red") +
  theme_minimal()


