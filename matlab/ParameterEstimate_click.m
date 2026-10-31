% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% This code is used to estimate the attention parameters and the cognitive
% precision parameters separately for the simple and complex treatments
%
% Function used in this code: findbest_click.m
% Date: 01/10/2025
% Created by Cuimin Ba
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Prepare data

clear all

% read datasets
T_binary = readtable('../analysis data/simple.xls');
T_five = readtable('../analysis data/complex.xls');

% get information from the datasets
Posterior_Bayesian = T_binary(:,["ba","bb"]);
Posterior_hat = T_binary(:,["pa","pb"]);
Spec = T_binary(:,["da","db"]);
Click = T_binary(:,["click"]);
Posterior_Bayesian = Posterior_Bayesian{:,:};
Posterior_hat = Posterior_hat{:,:};
Click = Click{:,:};
Spec = Spec{:,:};
Prior = 50;

Posterior_Bayesian5 = T_five(:,["ba","bb","bc","bd","be"]);
Posterior_hat5 = T_five(:,["pa","pb","pc","pd","pe"]);
Spec5 = T_five(:,["da","db","dc","dd","de"]);
Click5 = T_five(:,["click"]);
Posterior_Bayesian5 = Posterior_Bayesian5{:,:};
Posterior_hat5 = Posterior_hat5{:,:};
Click5 = Click5{:,:};
Spec5 = Spec5{:,:};
Prior5 = 20;

% initialize grid
Alpha = 1:0.01:2; % parameter grid
Lambda = 0:0.01:1; % parameter grid

%% Estimate for the simple treatment
[bestalpha, bestlambda, ~] = findbest_click(Posterior_Bayesian, Posterior_hat, Prior, Spec, Click, Alpha, Lambda);


%% Estimate for the complex treatment
[bestalpha5, bestlambda5, ~] = findbest_click(Posterior_Bayesian5, Posterior_hat5, Prior5, Spec5, Click5, Alpha, Lambda);


%% Compute standard error and confidence interval using bootstrap - simple

% initialize grid - narrow down to save time
Alpha = 1:0.01:2; % parameter grid
Lambda = 0:0.01:1; % parameter grid

B = 300;
bestPara_BS = zeros(B,3);
N = length(Posterior_Bayesian);

for b = 1:B
    rng(b);
    train = randi(N, [N, 1]);
    [bestPara_BS(b,1), bestPara_BS(b,2), ~] = ...
    findbest_click(Posterior_Bayesian(train,:), Posterior_hat(train,:), Prior, Spec(train,:), Click(train,:), Alpha, Lambda);
    disp(['completed bootstrap ', num2str(b),'/',num2str(B)])
end

alpha_lb = prctile(bestPara_BS(:,1), 2.5);
alpha_ub = prctile(bestPara_BS(:,1), 97.5);
lambda_lb = prctile(bestPara_BS(:,2), 2.5); 
lambda_ub = prctile(bestPara_BS(:,2), 97.5); 

%% Compute standard error and confidence interval using bootstrap - complex

% initialize grid
Alpha = 1:0.01:2; % parameter grid
Lambda = 0:0.01:1; % parameter grid

B = 300;
bestPara_BS5 = zeros(B,3);
N5 = length(Posterior_Bayesian5);

for b = 1:B
    rng(b);
    train5 = randi(N, [N, 1]);
    [bestPara_BS5(b,1), bestPara_BS5(b,2), ~] = ...
    findbest_click(Posterior_Bayesian5(train5,:), Posterior_hat5(train5,:), Prior5, Spec5(train5,:), Click5(train5,:), Alpha, Lambda);
    disp(['completed bootstrap ', num2str(b),'/',num2str(B)])
end
timeElapsed = toc

alpha_lb5 = prctile(bestPara_BS5(:,1), 2.5);
alpha_ub5 = prctile(bestPara_BS5(:,1), 97.5);
lambda_lb5 = prctile(bestPara_BS5(:,2), 2.5); 
lambda_ub5 = prctile(bestPara_BS5(:,2), 97.5); 
