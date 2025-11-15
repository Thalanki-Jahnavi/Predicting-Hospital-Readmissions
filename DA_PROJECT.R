# Load required libraries
library(dplyr)
library(ROSE)
library(randomForest)
library(caret)
library(pROC)
library(ggplot2)
library(pdp)

# Load data
data <- read.csv("diabetic_data.csv")
str(data)
summary(data)

# Handle missing values: Replace "?" with NA
data[data == "?"] <- NA

# Remove ID columns if present
data <- data %>%
  select(-encounter_id, -patient_nbr)

# Remove rows with any NA (complete cases)
data <- na.omit(data)

# Convert character columns to factors
char_cols <- sapply(data, is.character)
data[, char_cols] <- lapply(data[, char_cols], as.factor)

# Handle high-cardinality factors (>53 levels) to avoid randomForest error
# Identify columns with too many levels
high_card_cols <- sapply(data, function(x) is.factor(x) && nlevels(x) > 53)
if(any(high_card_cols)) {
  problem_cols <- names(data)[high_card_cols]
  cat("High-cardinality columns detected (removing to fix randomForest limit):\n")
  print(problem_cols) 
  data <- data %>% select(-all_of(problem_cols))
  cat("Removed. Proceeding with", ncol(data), "columns.\n")
}

data$readmitted <- as.factor(ifelse(data$readmitted == "<30", "Yes", "No"))

set.seed(123)
trainIndex <- createDataPartition(data$readmitted, p = 0.7, list = FALSE)
train <- data[trainIndex, ]
test  <- data[-trainIndex, ]

# Filter to numeric/factor columns only (applied to both train and test)
train <- train %>%
  select_if(function(x) is.numeric(x) || is.factor(x))
test <- test %>%
  select_if(function(x) is.numeric(x) || is.factor(x))

# Balance training data using ROSE (oversampling)
train_balanced <- ROSE(readmitted ~ ., data = train, seed = 1)$data
table(train_balanced$readmitted)  # Check balance

# Train Random Forest model
set.seed(123)
rf_model <- randomForest(readmitted ~ ., data = train_balanced, ntree = 100, importance = TRUE)
print(rf_model)

# Predictions on test set
pred <- predict(rf_model, newdata = test)  # Class predictions
pred_prob <- predict(rf_model, newdata = test, type = "prob")[, "Yes"]  # Probabilities for "Yes"

# Confusion Matrix
conf_mat <- confusionMatrix(pred, test$readmitted, positive = "Yes")
print(conf_mat)

# ROC Curve and AUC using probabilities (more accurate)
roc_obj <- roc(response = test$readmitted,
               predictor = pred_prob,
               levels = levels(test$readmitted),  # Ensure "No", "Yes" order
               direction = "<")  # For positive class "Yes" (higher prob → positive)
auc_val <- auc(roc_obj)
plot(roc_obj, col = "blue", lwd = 3, main = "ROC Curve - Random Forest")
text(0.6, 0.4, paste("AUC =", round(auc_val, 3)), col = "darkred", cex = 1.2)

# Feature Importance Plot (Top 20)
imp_df <- as.data.frame(importance(rf_model))
imp_df$Feature <- rownames(imp_df)
top_features <- imp_df %>%
  arrange(desc(MeanDecreaseGini)) %>%
  head(20)

ggplot(top_features, aes(x = reorder(Feature, MeanDecreaseGini), 
                         y = MeanDecreaseGini, fill = MeanDecreaseGini)) +
  geom_bar(stat = "identity", color = "black") +
  coord_flip() +
  labs(title = "Top 20 Important Features (Random Forest)",
       x = "Features",
       y = "Importance (Mean Decrease Gini)") +
  theme_minimal(base_size = 13) +
  scale_fill_gradient(low = "#69b3a2", high = "#1f78b4") +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))

# Partial Dependence Plot for 'time_in_hospital' (if exists)
if ("time_in_hospital" %in% names(train_balanced)) {
  pd <- partial(rf_model, pred.var = "time_in_hospital", train = train_balanced)
  plotPartial(pd, main = "Partial Dependence: time_in_hospital",
              xlab = "Time in Hospital (days)", ylab = "Readmission Probability")
}

# Save the model
saveRDS(rf_model, file = "rf_readmission_model.rds")
message("✅ Random Forest model saved as rf_readmission_model.rds")

