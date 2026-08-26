# Predicting Hospital Readmissions

## 📌 Project Overview

Hospital readmissions within 30 days of discharge are a major challenge for healthcare organizations. Early identification of patients who are at higher risk of readmission can help healthcare providers take preventive measures and improve patient care.

This project develops a **Machine Learning model using the Random Forest algorithm** to predict whether a patient is likely to be readmitted to the hospital within 30 days.

The project includes data preprocessing, exploratory data analysis, class balancing, model training, evaluation, and visualization.

---

## 🎯 Objectives

* Predict the likelihood of hospital readmission within 30 days.
* Perform data preprocessing and cleaning.
* Analyze important patient-related features.
* Handle class imbalance in the dataset.
* Train a Random Forest classification model.
* Evaluate model performance using appropriate metrics.
* Visualize important findings and model results.

---

## 🛠️ Technologies Used

* **Programming Language:** R
* **Machine Learning:** Random Forest
* **Data Processing:** R Data Frames, Data Cleaning
* **Data Visualization:** ggplot2
* **Imbalanced Data Handling:** SMOTE / ROSE
* **Model Evaluation:** Confusion Matrix, ROC Curve, AUC
* **Dataset:** Synthetic Hospital Readmission Dataset

---

## 📂 Project Structure

```text
Predicting-Hospital-Readmissions/
│
├── DA_PROJECT.R
├── hospital_readmissions_synthetic.csv
└── README.md
```

### Files Description

**DA_PROJECT.R**
Contains the complete R implementation including data preprocessing, exploratory analysis, class balancing, model training, prediction, and evaluation.

**hospital_readmissions_synthetic.csv**
Synthetic dataset containing patient and hospital-related information used for building the prediction model.

**README.md**
Project documentation and setup information.

---

## 🔄 Project Workflow

```text
Dataset
   ↓
Data Cleaning & Preprocessing
   ↓
Exploratory Data Analysis
   ↓
Feature Preparation
   ↓
Class Balancing
   ↓
Random Forest Model
   ↓
Prediction
   ↓
Model Evaluation
   ↓
Visualization & Insights
```

---

## 🤖 Machine Learning Model

### Random Forest

Random Forest is an ensemble machine learning algorithm that combines multiple decision trees to make predictions.

In this project, Random Forest is used as a **classification model** to predict hospital readmission risk.

The model helps identify patterns in patient and hospital-related features that may be associated with readmission.

---

## 📊 Model Evaluation

The model can be evaluated using:

* Accuracy
* Precision
* Recall
* F1-Score
* Confusion Matrix
* ROC Curve
* Area Under the Curve (AUC)

These metrics help assess how effectively the model identifies patients who are at risk of readmission.

---

## 📈 Data Analysis

The project performs exploratory data analysis to understand:

* Patient characteristics
* Distribution of readmission outcomes
* Relationships between important variables
* Class distribution
* Model performance
* Important predictive features

Visualizations are created to make the results easier to understand.

---

## ⚖️ Handling Class Imbalance

Hospital readmission datasets can contain an unequal number of readmitted and non-readmitted patients.

To address this issue, the project uses class-balancing techniques such as **SMOTE and/or ROSE** to improve the model's ability to identify the minority class.

---

## 🚀 How to Run the Project

### 1. Clone the repository

```bash
git clone https://github.com/Thalanki-Jahnavi/Predicting-Hospital-Readmissions.git
```

### 2. Open the project in RStudio

Open:

```text
DA_PROJECT.R
```

### 3. Install required packages

Install the required R packages used in the project.

For example:

```r
install.packages("randomForest")
install.packages("ggplot2")
install.packages("caret")
install.packages("pROC")
install.packages("ROSE")
```

### 4. Run the R script

Execute the code in `DA_PROJECT.R`.

Make sure the dataset file is located in the project directory:

```text
hospital_readmissions_synthetic.csv
```

---

## 💡 Key Outcomes

The project demonstrates how machine learning can be applied to healthcare data to identify patients who may be at increased risk of hospital readmission.

The analysis also demonstrates the importance of:

* Data preprocessing
* Exploratory data analysis
* Handling imbalanced datasets
* Selecting suitable classification algorithms
* Evaluating models using multiple performance metrics

---

## 🔮 Future Enhancements

* Compare Random Forest with Logistic Regression, XGBoost, and other classification algorithms.
* Build an interactive dashboard for healthcare professionals.
* Add feature importance analysis.
* Improve model performance through hyperparameter tuning.
* Deploy the model as a web application.
* Use a real-world hospital dataset for further validation.

---

## 👩‍💻 Author

**Thalanki Jahnavi**

GitHub: [Thalanki-Jahnavi](https://github.com/Thalanki-Jahnavi)
