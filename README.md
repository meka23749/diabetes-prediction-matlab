# Diabetes Prediction using Machine Learning in MATLAB

Binary classification model to predict diabetes in patients based on clinical data.
Trained on the Pima Indians Diabetes Dataset using a Neural Network in MATLAB.

## Dataset
- Source: Pima Indians Diabetes Dataset
- Patients: female, min. 21 years old
- Features: 8 clinical inputs (Glucose, BMI, Age, Blood Pressure, ...)
- Target: Diabetes (1) or No Diabetes (0)

## Model
- Type: Neural Network (single neuron / logistic classifier)
- Activation: Sigmoid
- Split: Training / Validation / Test

## Results
| Dataset    | Accuracy |
|------------|----------|
| Training   | 78.1 %   |
| Validation | 78.3 %   |
| Test       | 82.6 %   |
| Overall    | 78.8 %   |

## Structure
- src/        MATLAB scripts
- data/       Dataset (CSV)
- results/    Confusion Matrix, ROC curves
- docs/       Technical documentation

## Tools
- MATLAB R2026a
- Statistics and Machine Learning Toolbox
- Deep Learning Toolbox

## Author
Steve Meka
