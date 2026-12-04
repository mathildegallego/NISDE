% talay_tubaro_bs_payoffs.m
clear; clc; close all;

rng(500);

%% Parameters
T     = 1;
s0    = 1;
r     = 0.05;
sigma = 0.25;
K     = 1;

% Smooth payoff parameter.
% Use epsSmooth = 0.2*K to see the high-order effect more clearly.
% Use epsSmooth = 0.05*K to be closer to the call payoff.
epsSmooth = 0.2*K;

% Time steps
kvals = 2:6;
dt = 2.^(-kvals);

% Monte Carlo samples
M = 2e6;

% Antithetic variance reduction
useAntithetic = true;

if useAntithetic && mod(M,2) ~= 0
    error('M must be even when using antithetic variables.');
end

disc = exp(-r*T);

%% Storage
errSmooth = zeros(length(dt),3);   % EM, TT2, TT3
errCall   = zeros(length(dt),3);

for j = 1:length(dt)

    h = dt(j);
    N = round(T/h);

    if mod(N,4) ~= 0
        error('N must be divisible by 4.');
    end

    S_h  = s0*ones(M,1);   % timestep h
    S_2h = s0*ones(M,1);   % timestep 2h
    S_4h = s0*ones(M,1);   % timestep 4h

    Wtot = zeros(M,1);
    dW2  = zeros(M,1);
    dW4  = zeros(M,1);

    for n = 1:N

        if useAntithetic
            Z  = randn(M/2,1);
            dW = sqrt(h)*[Z; -Z];
        else
            dW = sqrt(h)*randn(M,1);
        end

        Wtot = Wtot + dW;

        % Fine Euler path, timestep h
        S_h = S_h + r*S_h*h + sigma*S_h.*dW;

        % Accumulate increments for the coarse paths
        dW2 = dW2 + dW;
        dW4 = dW4 + dW;

        % Euler path with timestep 2h
        if mod(n,2) == 0
            S_2h = S_2h + r*S_2h*(2*h) + sigma*S_2h.*dW2;
            dW2(:) = 0;
        end

        % Euler path with timestep 4h
        if mod(n,4) == 0
            S_4h = S_4h + r*S_4h*(4*h) + sigma*S_4h.*dW4;
            dW4(:) = 0;
        end

    end

    % Exact terminal value driven by the same Brownian path
    S_ex = s0*exp((r - 0.5*sigma^2)*T + sigma*Wtot);

    %% Smooth payoff
    F_h  = 0.5*(S_h  - K + sqrt((S_h  - K).^2 + epsSmooth^2));
    F_2h = 0.5*(S_2h - K + sqrt((S_2h - K).^2 + epsSmooth^2));
    F_4h = 0.5*(S_4h - K + sqrt((S_4h - K).^2 + epsSmooth^2));
    F_ex = 0.5*(S_ex - K + sqrt((S_ex - K).^2 + epsSmooth^2));

    errSmooth(j,1) = abs(disc*mean(F_h - F_ex));
    errSmooth(j,2) = abs(disc*mean(2*F_h - F_2h - F_ex));
    errSmooth(j,3) = abs(disc*mean((8/3)*F_h - 2*F_2h + (1/3)*F_4h - F_ex));

    %% Nonsmooth call payoff
    F_h  = max(S_h  - K,0);
    F_2h = max(S_2h - K,0);
    F_4h = max(S_4h - K,0);
    F_ex = max(S_ex - K,0);

    errCall(j,1) = abs(disc*mean(F_h - F_ex));
    errCall(j,2) = abs(disc*mean(2*F_h - F_2h - F_ex));
    errCall(j,3) = abs(disc*mean((8/3)*F_h - 2*F_2h + (1/3)*F_4h - F_ex));

    fprintf('dt = %.5e\n', h);
    fprintf('Smooth: EM = %.5e, TT2 = %.5e, TT3 = %.5e\n', ...
        errSmooth(j,1), errSmooth(j,2), errSmooth(j,3));
    fprintf('Call:   EM = %.5e, TT2 = %.5e, TT3 = %.5e\n\n', ...
        errCall(j,1), errCall(j,2), errCall(j,3));

end

%% Observed rates
rateSmooth = zeros(3,1);
rateCall   = zeros(3,1);

for q = 1:3
    pSmooth = polyfit(log(dt),log(errSmooth(:,q))',1);
    pCall   = polyfit(log(dt),log(errCall(:,q))',1);

    rateSmooth(q) = pSmooth(1);
    rateCall(q)   = pCall(1);
end

fprintf('Observed rates, smooth payoff:\n');
fprintf('EM  = %.3f\n', rateSmooth(1));
fprintf('TT2 = %.3f\n', rateSmooth(2));
fprintf('TT3 = %.3f\n\n', rateSmooth(3));

fprintf('Observed rates, call payoff:\n');
fprintf('EM  = %.3f\n', rateCall(1));
fprintf('TT2 = %.3f\n', rateCall(2));
fprintf('TT3 = %.3f\n\n', rateCall(3));

%% Reference slopes
refSmooth1 = errSmooth(1,1)*(dt/dt(1));
refSmooth2 = errSmooth(1,2)*(dt/dt(1)).^2;
refSmooth3 = errSmooth(1,3)*(dt/dt(1)).^3;

refCall1 = errCall(1,1)*(dt/dt(1));
refCall2 = errCall(1,2)*(dt/dt(1)).^2;
refCall3 = errCall(1,3)*(dt/dt(1)).^3;

%% Plot
if ~exist('figures','dir')
    mkdir('figures');
end

figure;

subplot(1,2,1)
loglog(dt,errSmooth(:,1),'bo-','LineWidth',2,'MarkerSize',7);
hold on
loglog(dt,errSmooth(:,2),'rs-','LineWidth',2,'MarkerSize',7);
loglog(dt,errSmooth(:,3),'kd-','LineWidth',2,'MarkerSize',7);
loglog(dt,refSmooth1,'b--','LineWidth',1.5);
loglog(dt,refSmooth2,'r--','LineWidth',1.5);
loglog(dt,refSmooth3,'k--','LineWidth',1.5);
hold off
grid on
xlabel('\Delta t','FontSize',20);
ylabel('weak error','FontSize',20);
title(['Smooth payoff, \epsilon = ',num2str(epsSmooth)],'FontSize',20);
legend('EM','TT2','TT3','\Delta t','\Delta t^2','\Delta t^3', ...
    'Location','SouthEast');
set(gca,'FontSize',18);

subplot(1,2,2)
loglog(dt,errCall(:,1),'bo-','LineWidth',2,'MarkerSize',7);
hold on
loglog(dt,errCall(:,2),'rs-','LineWidth',2,'MarkerSize',7);
loglog(dt,errCall(:,3),'kd-','LineWidth',2,'MarkerSize',7);
loglog(dt,refCall1,'b--','LineWidth',1.5);
loglog(dt,refCall2,'r--','LineWidth',1.5);
loglog(dt,refCall3,'k--','LineWidth',1.5);
hold off
grid on
xlabel('\Delta t','FontSize',20);
ylabel('weak error','FontSize',20);
title('Call payoff','FontSize',20);
legend('EM','TT2','TT3','\Delta t','\Delta t^2','\Delta t^3', ...
    'Location','SouthEast');
set(gca,'FontSize',18);

saveas(gcf,'figures/talay_tubaro_bs_payoffs.png');