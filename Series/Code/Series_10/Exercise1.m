clear;

%% Data

rng(2022);

lambda = 2;
mu = 0.1;
X0 = 1;

T = 1;
DeltaTs = 2.^(-10:-4);
nTrajectories = 10^4;

%% Errors

weakError = nan(1, length(DeltaTs));

for i = 1:length(DeltaTs)
    
    DeltaT = DeltaTs(i);
    N = T/DeltaT;
    
    rn = randi(2, nTrajectories, N);
    xi = sqrt(DeltaT)*(rn==1) - sqrt(DeltaT)*(rn==2);
    X_MEM = X0*prod(1 + lambda*DeltaT + mu*xi, 2);
    
    weakError(i) = abs(mean(X_MEM) - exp(lambda*T));

end

%% Figures

figure;
loglog(DeltaTs, weakError, 's:', 'Linewidth', 2);
hold on;
loglog(DeltaTs, 5*DeltaTs, '--', 'Linewidth', 2);
xlabel('{\Delta}t', 'Fontsize', 20);
ylim([0.005, 3]);
legend('modified Euler-Maruyama', 'Order 1', 'Location', 'best', 'Fontsize', 20);
set(gca, 'FontSize', 20);
%saveas(gcf, 'figures/exercise2.png');