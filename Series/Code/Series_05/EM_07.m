clear;
close all;
clc;
%% Data

rng(2022);

alpha = 0.2;

mu = 2;
sigma =1;
X0 = 1;
T = 1;

DeltaTs = [0.1,0.05,0.01,0.005,0.001,0.0005];
nTrajectories = 1;

%% Exact solution

DeltaT_min = DeltaTs(end);
nSteps_min = T/DeltaT_min;

dW = sqrt(DeltaT_min)*randn(nTrajectories, nSteps_min);
W = [zeros(nTrajectories, 1), cumsum(dW, 2)];

vecT = 0:DeltaT_min:T;

X_true = zeros(nTrajectories,nSteps_min+1);
X_true(:,1) = X0;

for t = 2:nSteps_min+1
  X_true(:,t) = X0*exp((mu-0.5*sigma^2)*vecT(t) + sigma*W(:,t));
end

%% Rate

error_sup = zeros(length(DeltaTs),1);
error_alpha_sup = zeros(length(DeltaTs),1);


for i = 1:length(DeltaTs)
    
    DeltaT = DeltaTs(i);
    ratio = DeltaT/DeltaT_min;
    nSteps = T/DeltaT;
    
    dW_num = W(:, 1+ratio:ratio:end) - W(:, 1:ratio:end-ratio);
   
    error = zeros(nSteps,1);
    error_alpha = zeros(nSteps,1);
    
    X_n = zeros(1,1+nSteps);
    X_n(:,1) = X0;

    for j = 1:nSteps
        X_n(:,j+1) = X_n(:,j).*(1 + DeltaT*mu + sigma*dW_num(:,j));
        error(j) = abs(X_n(:,j+1) - X_true(:,floor((j*ratio)+1)));
        error_alpha(j) = abs(X_n(:,j+1) - X_true(:,floor((j*ratio)+1)));
    end

    error_sup(i) = max(error);
    error_alpha_sup(i) = max(error_alpha);
end

%% Figures
 
figure;
xvals = DeltaTs;

loglog(xvals, error_sup, 's:', 'Linewidth', 2); hold on;

% reference slope 1/2
ref = xvals.^(1/2);
ref = ref * (error_sup(end)/ref(end)); % scale

loglog(xvals, ref, '--', 'Linewidth', 2);

ylabel('$\max_{0 \leq n \leq N} |X(t_n) - X_n|$', ...
    'Fontsize', 20, 'Interpreter', 'latex');

xlabel('$\Delta t$', 'Fontsize', 20, 'Interpreter', 'latex');

legend({'$\max |X(t_n)-X_n|$', '$\propto (\Delta t)^{1/2}$'}, ...
    'Orientation', 'vertical', 'Fontsize', 20, ...
    'Location', 'southeast', 'Interpreter', 'latex');

saveas(gcf, 'figures/EM_07_M_1_dt.png');

close all 

figure;
xvals = (DeltaTs).^alpha;

loglog(xvals, error_alpha_sup, 'x:', 'LineWidth', 2); hold on;

% correct theoretical slope (in terms of x = (dt)^alpha)
p = 1/(2*alpha);
ref = xvals.^p;
ref = ref * (error_alpha_sup(end)/ref(end)); % scaling

loglog(xvals, ref, '--', 'LineWidth', 2);

ylabel('$\max_{0 \leq n \leq N} |X(t_n) - X_n|$', ...
    'FontSize', 20, 'Interpreter', 'latex');

xlabel('$(\Delta t)^{\alpha}$', ...
    'FontSize', 20, 'Interpreter', 'latex');

legend({'$\max_{0 \leq n \leq N}|X(t_n)-X_n|$', ...
        ['$\propto x^{1/(2\alpha)}$']}, ...
    'Orientation', 'vertical', ...
    'FontSize', 20, ...
    'Location', 'southeast', ...
    'Interpreter', 'latex');

saveas(gcf, 'figures/EM_07_M_1_alpha.png');
DeltaTs = [0.01,0.001];
nTrajectories = 10^3;

%% Exact solution

DeltaT_min = DeltaTs(end);
nSteps_min = T/DeltaT_min;

dW = sqrt(DeltaT_min)*randn(nTrajectories, nSteps_min);
W = [zeros(nTrajectories, 1), cumsum(dW, 2)];
vecT = 0:DeltaT_min:T;

X_true = zeros(nTrajectories, nSteps_min+1);
for t = 1:nSteps_min
  X_true(:,t) = X0.*exp((mu-0.5*sigma^2)*vecT(:,t) + sigma*W(:,t));
end

%% Rate

error_sup_M = zeros(nTrajectories, length(DeltaTs));
error_alpha_sup_M = zeros(nTrajectories, length(DeltaTs));


for i = 1:length(DeltaTs)
        
        DeltaT = DeltaTs(i);
        ratio = DeltaT/DeltaT_min;
        nSteps = T/DeltaT;
        
        dW_num = W(:, 1+ratio:ratio:end) - W(:, 1:ratio:end-ratio);
        X_n = zeros(nTrajectories,1+nSteps);
        X_n(:,1) = X0;
        
        error_M = zeros(nTrajectories, length(nSteps));
        error_alpha_M = zeros(nTrajectories, length(nSteps));
    
        for j = 1:nSteps
            X_n(:,j+1) = X_n(:,j).*(1 + DeltaT*mu + sigma*dW_num(:,j));
            error_M(:,j) = abs(X_n(:,j+1) - X_true(:,floor((j*ratio)+1)));
            error_alpha_M(:,j) = abs(X_n(:,j+1) - X_true(:,floor((j*ratio)+1)));
        end
       
        error_sup_M(:,i) = max(error_M,[],2)/(sqrt(DeltaT));
        error_alpha_sup_M(:,i) = max(error_alpha_M,[],2)/(DeltaT)^alpha;
end


%% Figures

figure;
histogram(error_sup_M(:,1));
xlabel('$Z_N = \frac{\max_{0\le n\le N}|X(t_n)-X_n|}{\sqrt{\Delta t}}$', ...
    'Interpreter','latex','FontSize',20);
title('$Z_N$ for $N=100$', 'Interpreter','latex','FontSize',20);
saveas(gcf, 'figures/EM_7_M_1000_N_100.png');

figure;
histogram(error_sup_M(:,2));
xlabel('$Z_N = \frac{\max_{0\le n\le N}|X(t_n)-X_n|}{\sqrt{\Delta t}}$', ...
    'Interpreter','latex','FontSize',20);
title('$Z_N$ for $N=1000$', 'Interpreter','latex','FontSize',20);
saveas(gcf, 'figures/EM_7_M_1000_N_1000.png');

figure;
histogram(error_alpha_sup_M(:,1));
xlabel('$Z_N^{\alpha} = \frac{\max_{0\le n\le N}|X(t_n)-X_n|}{(\Delta t)^{\alpha}}$', ...
    'Interpreter','latex','FontSize',20);
title('$Z_N^{\alpha}$ for $N=100$', 'Interpreter','latex','FontSize',20);
saveas(gcf, 'figures/EM_7_M_1000_N_100_alpha.png');

figure;
histogram(error_alpha_sup_M(:,2));
xlabel('$Z_N^{\alpha} = \frac{\max_{0\le n\le N}|X(t_n)-X_n|}{(\Delta t)^{\alpha}}$', ...
    'Interpreter','latex','FontSize',20);
title('$Z_N^{\alpha}$ for $N=1000$', 'Interpreter','latex','FontSize',20);
saveas(gcf, 'figures/EM_7_M_1000_N_1000_alpha.png');