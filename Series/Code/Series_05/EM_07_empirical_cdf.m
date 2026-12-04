clear;
close all;
clc;
%% Data

outDir = 'figures';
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

%% Figures: single trajectory
close all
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
 
%% ============================================================
%% PART B: Many trajectories, histograms + empirical CDFs
%% ============================================================

DeltaTs = [0.01, 0.001];   % N = 100, 1000
nTrajectories = 10^3;

%% Exact solution on finest grid
DeltaT_min = DeltaTs(end);
nSteps_min = round(T / DeltaT_min);

dW = sqrt(DeltaT_min) * randn(nTrajectories, nSteps_min);
W = [zeros(nTrajectories, 1), cumsum(dW, 2)];
vecT = 0:DeltaT_min:T;

X_true = zeros(nTrajectories, nSteps_min + 1);
X_true(:,1) = X0;
for t = 2:nSteps_min + 1
    X_true(:,t) = X0 .* exp((mu - 0.5 * sigma^2) * vecT(t) + sigma * W(:,t));
end

%% Errors over many trajectories
error_sup_M = zeros(nTrajectories, length(DeltaTs));        % Z_N
error_alpha_sup_M = zeros(nTrajectories, length(DeltaTs));  % Z_N^alpha

for i = 1:length(DeltaTs)

    DeltaT = DeltaTs(i);
    ratio = round(DeltaT / DeltaT_min);
    nSteps = round(T / DeltaT);

    dW_num = W(:, 1 + ratio:ratio:end) - W(:, 1:ratio:end-ratio);

    X_n = zeros(nTrajectories, nSteps + 1);
    X_n(:,1) = X0;

    error_M = zeros(nTrajectories, nSteps);

    for j = 1:nSteps
        X_n(:,j+1) = X_n(:,j) .* (1 + DeltaT * mu + sigma * dW_num(:,j));
        error_M(:,j) = abs(X_n(:,j+1) - X_true(:, j * ratio + 1));
    end

    error_sup_M(:,i) = max(error_M, [], 2) / sqrt(DeltaT);
    error_alpha_sup_M(:,i) = max(error_M, [], 2) / (DeltaT^alpha);
end

%% ------------------------------------------------------------
%% Histograms for Z_N
%% ------------------------------------------------------------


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

%% ------------------------------------------------------------
%% Empirical CDFs for Z_N
%% ------------------------------------------------------------

[f1, x1] = ecdf(error_sup_M(:,1));
[f2, x2] = ecdf(error_sup_M(:,2));

fig5 = figure;
stairs(x1, f1, 'LineWidth', 2);
grid on;
xlabel('$z$', 'FontSize', 18, 'Interpreter', 'latex');
ylabel('Empirical CDF', 'FontSize', 18);
title('Empirical CDF of $Z_N$ for $N=100$', 'FontSize', 16, 'Interpreter', 'latex');
saveas(fig5, fullfile(outDir, 'EM_07_ecdf_ZN_N100.png'));
savefig(fig5, fullfile(outDir, 'EM_07_ecdf_ZN_N100.fig'));

fig6 = figure;
stairs(x2, f2, 'LineWidth', 2);
grid on;
xlabel('$z$', 'FontSize', 18, 'Interpreter', 'latex');
ylabel('Empirical CDF', 'FontSize', 18);
title('Empirical CDF of $Z_N$ for $N=1000$', 'FontSize', 16, 'Interpreter', 'latex');
saveas(fig6, fullfile(outDir, 'EM_07_ecdf_ZN_N1000.png'));
savefig(fig6, fullfile(outDir, 'EM_07_ecdf_ZN_N1000.fig'));

%% Optional: compare both empirical CDFs in one figure
fig7 = figure;
stairs(x1, f1, 'LineWidth', 2);
hold on;
stairs(x2, f2, 'LineWidth', 2);
grid on;
xlabel('$z$', 'FontSize', 18, 'Interpreter', 'latex');
ylabel('Empirical CDF', 'FontSize', 18);
title('Comparison of empirical CDFs of $Z_N$', 'FontSize', 16, 'Interpreter', 'latex');
legend('$N=100$', '$N=1000$', 'Location', 'best', ...
    'FontSize', 16, 'Interpreter', 'latex');
saveas(fig7, fullfile(outDir, 'EM_07_ecdf_ZN_comparison.png'));
savefig(fig7, fullfile(outDir, 'EM_07_ecdf_ZN_comparison.fig'));

%% ------------------------------------------------------------
%% Histograms for Z_N^alpha
%% ------------------------------------------------------------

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


%% Optional: empirical CDFs for Z_N^alpha
[f3, x3] = ecdf(error_alpha_sup_M(:,1));
[f4, x4] = ecdf(error_alpha_sup_M(:,2));

fig10 = figure;
stairs(x3, f3, 'LineWidth', 2);
hold on;
stairs(x4, f4, 'LineWidth', 2);
grid on;
xlabel('$z$', 'FontSize', 18, 'Interpreter', 'latex');
ylabel('Empirical CDF', 'FontSize', 18);
title(['Comparison of empirical CDFs of $Z_N^\alpha$, $\alpha=$', num2str(alpha)], ...
    'FontSize', 16, 'Interpreter', 'latex');
legend('$N=100$', '$N=1000$', 'Location', 'best', ...
    'FontSize', 16, 'Interpreter', 'latex');
saveas(fig10, fullfile(outDir, 'EM_07_ecdf_ZN_alpha_comparison.png'));
savefig(fig10, fullfile(outDir, 'EM_07_ecdf_ZN_alpha_comparison.fig'));