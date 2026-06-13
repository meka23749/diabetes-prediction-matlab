%% Evaluate Model Performance
% Diabetes Prediction — Metrics Analysis

clc; clear; close all;

%% Load trained model
load('../data/trained_model.mat');

%% Load data
data = readtable('../data/diabetes.csv');
X = table2array(data(:, 1:8))';
Y = table2array(data(:, 9))';

%% Normalize
X = normalize(X, 'range');

%% Predictions
Y_pred = net(X);
Y_pred_class = round(Y_pred);

%% Metrics
TP = sum(Y == 1 & Y_pred_class == 1);
TN = sum(Y == 0 & Y_pred_class == 0);
FP = sum(Y == 0 & Y_pred_class == 1);
FN = sum(Y == 1 & Y_pred_class == 0);

Accuracy    = (TP + TN) / (TP + TN + FP + FN) * 100;
Precision   = TP / (TP + FP) * 100;
Recall      = TP / (TP + FN) * 100;
F1          = 2 * Precision * Recall / (Precision + Recall);
Specificity = TN / (TN + FP) * 100;

fprintf('=== Model Evaluation ===\n');
fprintf('Accuracy    : %.2f%%\n', Accuracy);
fprintf('Precision   : %.2f%%\n', Precision);
fprintf('Recall      : %.2f%%\n', Recall);
fprintf('F1-Score    : %.2f%%\n', F1);
fprintf('Specificity : %.2f%%\n', Specificity);

%% Confusion Matrix
figure;
plotconfusion(Y, Y_pred_class);
title('Confusion Matrix — Evaluation');

%% ROC
figure;
plotroc(Y, Y_pred);
title('ROC Curve — Evaluation');
