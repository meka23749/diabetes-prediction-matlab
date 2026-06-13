%% Train Neural Network Model
% Diabetes Prediction — Binary Classification

clc; clear; close all;

%% Load data
data = readtable('../data/diabetes.csv');
X = table2array(data(:, 1:8))';  % Features (transposed for MATLAB NN)
Y = table2array(data(:, 9))';    % Target

%% Normalize inputs
X = normalize(X, 'range');

%% Create Neural Network
net = patternnet(10);  % 1 hidden layer, 10 neurons

%% Configure split
net.divideParam.trainRatio = 0.70;  % 70% training
net.divideParam.valRatio   = 0.15;  % 15% validation
net.divideParam.testRatio  = 0.15;  % 15% test

%% Train
[net, tr] = train(net, X, Y);

%% Predictions
Y_pred = net(X);
Y_pred_class = round(Y_pred);

%% Confusion Matrix
figure;
plotconfusion(Y, Y_pred_class);
title('Confusion Matrix — All Data');

%% ROC Curve
figure;
plotroc(Y, Y_pred);
title('ROC Curve');

%% Accuracy
accuracy = sum(Y_pred_class == Y) / length(Y) * 100;
fprintf('Overall Accuracy: %.2f%%\n', accuracy);

%% Save model
save('../data/trained_model.mat', 'net', 'tr');
fprintf('Model saved.\n');
