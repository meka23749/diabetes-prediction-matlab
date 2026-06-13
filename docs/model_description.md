# Diabetes Prediction — Technical Description

## Objective
Binary classification to predict whether a patient has diabetes
based on 8 clinical features from the Pima Indians Diabetes Dataset.

## Dataset
| Feature                  | Unit    | Description                          |
|--------------------------|---------|--------------------------------------|
| Pregnancies              | count   | Number of pregnancies                |
| Glucose                  | mg/dl   | Plasma glucose concentration         |
| BloodPressure            | mm Hg   | Diastolic blood pressure             |
| SkinThickness            | mm      | Triceps skin fold thickness          |
| Insulin                  | uU/ml   | 2-hour serum insulin                 |
| BMI                      | kg/m²   | Body mass index                      |
| DiabetesPedigreeFunction | —       | Family history of diabetes           |
| Age                      | years   | Patient age                          |
| Outcome                  | 0 or 1  | 0 = No Diabetes, 1 = Diabetes        |

## Model Architecture
- Type: Neural Network (patternnet)
- Hidden layer: 10 neurons
- Activation: Sigmoid
- Output: Binary (0 or 1)

## Training Configuration
| Parameter       | Value |
|----------------|-------|
| Training split  | 70 %  |
| Validation split| 15 %  |
| Test split      | 15 %  |
| Normalization   | Range [0,1] |

## Results
| Dataset    | Accuracy |
|------------|----------|
| Training   | 78.1 %   |
| Validation | 78.3 %   |
| Test       | 82.6 %   |
| Overall    | 78.8 %   |

## Key Observations
- No overfitting: Training, Validation and Test accuracy are similar
- Class 0 (healthy) is better predicted than Class 1 (diabetic)
- Class imbalance affects Class 1 recall

## Limitations
- Class imbalance in dataset
- No feature selection or hyperparameter tuning
- No comparison with other models (Random Forest, SVM, etc.)

## Next Steps
- Apply SMOTE or class weights to handle imbalance
- Compare with Random Forest, SVM, Gradient Boosting
- Hyperparameter tuning (hidden layers, neurons, learning rate)
- Deploy as MATLAB App
