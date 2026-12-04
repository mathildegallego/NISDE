 
clear; clc; close all;

rng(500);

% Parameters
T     = 1;
x0    = 1;
theta = 1.3;
mu    = 0.5;
sigma = 0.3;

% Time steps
kvals = 2:5;
dt = 2.^(-kvals);

% Monte Carlo samples
M = 5e7;

% Exact value of E[X_T]
Pexact = mu + (x0 - mu)*exp(-theta*T);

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

    for n = 1:N

        dW = sqrt(h)*randn(M,1);

        % Fine Euler path
        Xh = Xh + theta*(mu - Xh)*h + sigma*dW;

        % Accumulate Brownian increments for coarse paths
        dW2 = dW2 + dW;
        dW4 = dW4 + dW;

        % Coarse Euler path with step 2h
        if mod(n,2) == 0
            X2h = X2h + theta*(mu - X2h)*(2*h) + sigma*dW2;
            dW2(:) = 0;
        end

        % Coarse Euler path with step 4h
        if mod(n,4) == 0
            X4h = X4h + theta*(mu - X4h)*(4*h) + sigma*dW4;
            dW4(:) = 0;
        end

    end

    % Monte Carlo estimators
    PEM_h  = mean(Xh);
    PEM_2h = mean(X2h);
    PEM_4h = mean(X4h);

    % Talay--Tubaro extrapolations
    PTT2 = 2*PEM_h - PEM_2h;

    PTT3 = (8*PEM_h - 6*PEM_2h + PEM_4h)/3;

    % Errors
    err_EM(j)  = abs(PEM_h - Pexact);
    err_TT2(j) = abs(PTT2  - Pexact);
    err_TT3(j) = abs(PTT3  - Pexact);

    fprintf('dt = %.5e, EM = %.5e, TT2 = %.5e, TT3 = %.5e\n', ...
        h, err_EM(j), err_TT2(j), err_TT3(j));

end

 
pEM  = polyfit(log(dt),log(err_EM),1);
pTT2 = polyfit(log(dt),log(err_TT2),1);
pTT3 = polyfit(log(dt),log(err_TT3),1);

fprintf('\nObserved rates:\n');
fprintf('EM  = %.3f\n', pEM(1));
fprintf('TT2 = %.3f\n', pTT2(1));
fprintf('TT3 = %.3f\n', pTT3(1));

 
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
ylabel('|E[X_T]-E[X_N]|','Interpreter','tex','FontSize',20);

legend( ...
    sprintf('EM, rate %.2f',pEM(1)), ...
    sprintf('TT2, rate %.2f',pTT2(1)), ...
    sprintf('TT3, rate %.2f',pTT3(1)), ...
    '\Delta t', '\Delta t^2', '\Delta t^3', ...
    'Location','SouthEast');

title('Talay-Tubaro extrapolation for Euler-Maruyama','FontSize',20);
set(gca,'FontSize',20);

saveas(gcf,'figures/talay_tubaro_ou_em.png');