clear; clc; close all;

%% Parameters
T      = 1;
X0     = 1;
M      = 1e5;
delta  = 2^(-10);
Nfine  = round(T/delta);

pvals  = 1:4;
Lvals  = 1:5;                      % Delta t = 2^l * delta
Dtvals = (2.^Lvals)*delta;

cols = lines(length(pvals));

%% ============================================================
%% Generate fine Brownian increments once
%% ============================================================
rng(1);
dWfine = sqrt(delta)*randn(M,Nfine);

%% ============================================================
%% MODEL 1
%% dX = lambda X dt + mu X dW
%% ============================================================
lambda = 2;
mu     = 1;

% Exact solution at T using the SAME Brownian paths
W_T = sum(dWfine,2);
Xexact_1 = X0 * exp((lambda - 0.5*mu^2)*T + mu*W_T);

err_1 = zeros(length(pvals), length(Dtvals));

for j = 1:length(Lvals)
    R  = 2^Lvals(j);          % number of fine steps per coarse step
    Dt = Dtvals(j);
    N  = round(T/Dt);

    % Coarse Brownian increments: sum consecutive blocks of fine increments
    dWc = zeros(M,N);
    for n = 1:N
        idx = (n-1)*R + (1:R);
        dWc(:,n) = sum(dWfine(:,idx), 2);
    end

    % Euler-Maruyama
    Y = X0*ones(M,1);
    for n = 1:N
        Y = Y + lambda*Y*Dt + mu*Y.*dWc(:,n);
    end

    e = abs(Y - Xexact_1);

    for k = 1:length(pvals)
        p = pvals(k);
        err_1(k,j) = mean(e.^p)^(1/p);
    end
end

% Estimate C_p for order 1/2
Cp_1 = err_1 ./ sqrt(Dtvals);
Cp_1_est = mean(Cp_1,2);

figure;
clf;                 % <-- force clean axes
set(gca,'XScale','log','YScale','log');  % <-- explicitly set log axes
hold on; grid on;
for k = 1:length(pvals)
    loglog(Dtvals, err_1(k,:), '-o', ...
        'Color', cols(k,:), ...
        'LineWidth', 1.8, ...
        'MarkerSize', 7, ...
        'DisplayName', sprintf('p=%d', pvals(k)));

    ref = Cp_1_est(k) * sqrt(Dtvals);
    loglog(Dtvals, ref, '--', ...
        'Color', cols(k,:), ...
        'LineWidth', 1.4, ...
        'HandleVisibility', 'off');
end
xlabel('\Delta t');
ylabel('e_{\Delta t}^{s,p}');
%title('Model 1');
legend('Location','northwest');
set(gca,'FontSize',20);
saveas(gcf, 'figures/exercise2.png');

%% ============================================================
%% MODEL 2
%% dX = -lambda X dt + mu dW
%% ============================================================
lambda = 2;
mu     = 1;

% Exact solution on fine grid:
% X_{n+1} = exp(-lambda*delta) X_n + mu * I_n
% where I_n = integral_{t_n}^{t_{n+1}} exp(-lambda(t_{n+1}-s)) dW(s)
%
% To couple exactly with dWfine(:,n), write
% I_n = alpha * dW_n + beta * Z_n
% with Z_n ~ N(0,1) independent.

a      = exp(-lambda*delta);
alpha  = (1 - exp(-lambda*delta)) / (lambda*delta);
varI   = (1 - exp(-2*lambda*delta)) / (2*lambda);
beta2  = varI - alpha^2 * delta;
beta   = sqrt(max(beta2,0));

Zfine = randn(M,Nfine);

Xexact_2 = X0*ones(M,1);
for n = 1:Nfine
    I_n = alpha*dWfine(:,n) + beta*Zfine(:,n);
    Xexact_2 = a*Xexact_2 + mu*I_n;
end

err_2 = zeros(length(pvals), length(Dtvals));

for j = 1:length(Lvals)
    R  = 2^Lvals(j);
    Dt = Dtvals(j);
    N  = round(T/Dt);

    dWc = zeros(M,N);
    for n = 1:N
        idx = (n-1)*R + (1:R);
        dWc(:,n) = sum(dWfine(:,idx), 2);
    end

    % Euler-Maruyama
    Y = X0*ones(M,1);
    for n = 1:N
        Y = Y - lambda*Y*Dt + mu*dWc(:,n);
    end

    e = abs(Y - Xexact_2);

    for k = 1:length(pvals)
        p = pvals(k);
        err_2(k,j) = mean(e.^p)^(1/p);
    end
end

% Estimate C_p for order 1
Cp_2 = err_2 ./ Dtvals;
Cp_2_est = mean(Cp_2,2);

figure;
clf;                 % <-- force clean axes
set(gca,'XScale','log','YScale','log');  % <-- explicitly set log axes
hold on; grid on;
for k = 1:length(pvals)
    loglog(Dtvals, err_2(k,:), '-o', ...
        'Color', cols(k,:), ...
        'LineWidth', 1.8, ...
        'MarkerSize', 7, ...
        'DisplayName', sprintf('p=%d', pvals(k)));

    ref = Cp_2_est(k) * Dtvals;
    loglog(Dtvals, ref, '--', ...
        'Color', cols(k,:), ...
        'LineWidth', 1.4, ...
        'HandleVisibility', 'off');
end
xlabel('\Delta t');
ylabel('e_{\Delta t}^{s,p}');
%title('Model 2');
legend('Location','northwest');
set(gca,'FontSize',20);
saveas(gcf, 'figures/exercise_OU_strong.png');

%% Print constants
disp('Estimated constants C_p for model 1 (order 1/2):');
for k = 1:length(pvals)
    fprintf('p=%d: C_p approx %.6f\n', pvals(k), Cp_1_est(k));
end

disp('Estimated constants C_p for model 2 (order 1):');
for k = 1:length(pvals)
    fprintf('p=%d: C_p approx %.6f\n', pvals(k), Cp_2_est(k));
end