%% Load and Prepare Dataset
% Diabetes Prediction — Pima Indians Dataset

clc; clear; close all;

%% Load data
data = readtable('../data/diabetes.csv');

%% Separate inputs and output
X = table2array(data(:, 1:8));   % 8 clinical features
Y = table2array(data(:, 9));     % Target: 0 = No Diabetes, 1 = Diabetes

%% Display basic info
fprintf('Dataset size: %d patients, %d features\n', size(X,1), size(X,2));
fprintf('Diabetes cases: %d (%.1f%%)\n', sum(Y==1), mean(Y==1)*100);
fprintf('Healthy cases:  %d (%.1f%%)\n', sum(Y==0), mean(Y==0)*100);

%% Feature names
features = {'Pregnancies', 'Glucose', 'BloodPressure', 'SkinThickness', ...
            'Insulin', 'BMI', 'DiabetesPedigree', 'Age'};

%% Basic statistics
fprintf('\nFeature Statistics:\n');
for i = 1:length(features)
    fprintf('  %s: mean=%.2f, std=%.2f\n', features{i}, mean(X(:,i)), std(X(:,i)));
end
