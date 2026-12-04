% talay_tubaro_gbm_em_control_variate.m
clear; clc; close all;

%rng(500);

% Parameters for GBM: dX = r X dt + sigma X dW
T     = 1;
x0    = 1;
r     = 0.5;
sigma = 0.3;

% Time steps
kvals = 2:6;
dt = 2.^(-kvals);

% Monte Carlo samples
M = 5e7;   % usually enough with control variate

% Exact value of E[X_T]
Pexact = x0*exp(r*T);

% Storage
err_EM  = zeros(size(dt));
err_TT2 = zeros(size(dt));
err_TT3 = zeros(size(dt));

for j = 1:length(dt)

    h = dt(j);
    N = round(T/h);

    Xh  = x0*ones(M,1);   % Euler with step h
    X2h = x0*ones(M,1);   % Euler with step 2h
    X4h = x0*ones(M,1);   % Euler with step 4h

    dW2 = zeros(M,1);
    dW4 = zeros(M,1);
    WT  = zeros(M,1);     % total Brownian motion W_T

    for n = 1:N

        dW = sqrt(h)*randn(M,1);

        % Store Brownian motion at final time
        WT = WT + dW;

        % Fine Euler path
        Xh = Xh + r*Xh*h + sigma*Xh.*dW;

        % Accumulate Brownian increments for coarse paths
        dW2 = dW2 + dW;
        dW4 = dW4 + dW;

        % Coarse Euler path with step 2h
        if mod(n,2) == 0
            X2h = X2h + r*X2h*(2*h) + sigma*X2h.*dW2;
            dW2(:) = 0;
        end

        % Coarse Euler path with step 4h
        if mod(n,4) == 0
            X4h = X4h + r*X4h*(4*h) + sigma*X4h.*dW4;
            dW4(:) = 0;
        end

    end

    % Exact GBM value on the same Brownian paths
    Xexact = x0*exp((r - 0.5*sigma^2)*T + sigma*WT);

    % Talay--Tubaro pathwise extrapolations
    XTT2 = 2*Xh - X2h;
    XTT3 = (8*Xh - 6*X2h + X4h)/3;

    % Errors using control variate form
    err_EM(j)  = abs(mean(Xh   - Xexact));
    err_TT2(j) = abs(mean(XTT2 - Xexact));
    err_TT3(j) = abs(mean(XTT3 - Xexact));

    fprintf('dt = %.5e, EM = %.5e, TT2 = %.5e, TT3 = %.5e\n', ...
        h, err_EM(j), err_TT2(j), err_TT3(j));

end

% Observed rates
pEM  = polyfit(log(dt),log(err_EM),1);
pTT2 = polyfit(log(dt),log(err_TT2),1);
pTT3 = polyfit(log(dt),log(err_TT3),1);

fprintf('\nObserved rates:\n');
fprintf('EM  = %.3f\n', pEM(1));
fprintf('TT2 = %.3f\n', pTT2(1));
fprintf('TT3 = %.3f\n', pTT3(1));

% Reference slopes
ref1 = err_EM(1)*(dt/dt(1));
ref2 = err_TT2(1)*(dt/dt(1)).^2;
ref3 = err_TT3(1)*(dt/dt(1)).^3;

% Plot
if ~exist('figures','dir')
    mkdir('figures');
end

figure;
loglog(dt,err_EM,'bo-','LineWidth',2,'MarkerSize',7);
hold on
loglog(dt,err_TT2,'rs-','LineWidth',2,'MarkerSize',7);
loglog(dt,err_TT3,'kd-','LineWidth',2,'MarkerSize',7);

loglog(dt,ref1,'b--','LineWidth',1.5);
loglog(dt,ref2,'r--','LineWidth',1.5);
loglog(dt,ref3,'k--','LineWidth',1.5);
hold off

grid on;
xlabel('\Delta t','FontSize',20);
ylabel('Weak error','Interpreter','tex','FontSize',20);

legend( ...
    sprintf('EM, rate %.2f',pEM(1)), ...
    sprintf('TT2, rate %.2f',pTT2(1)), ...
    sprintf('TT3, rate %.2f',pTT3(1)), ...
    '\Delta t', '\Delta t^2', '\Delta t^3', ...
    'Location','SouthEast');

title('Talay--Tubaro extrapolation for GBM Euler--Maruyama','FontSize',20);
set(gca,'FontSize',20);

saveas(gcf,'figures/talay_tubaro_gbm_em.png');