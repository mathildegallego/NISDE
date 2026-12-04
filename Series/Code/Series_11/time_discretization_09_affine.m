clear;

%% Data

rng(2022);

lambda = 2;
mu = 0.1;
c = 1;
X0 = 1;

T = 1;
DeltaTs = 2.^(-5:-1);
nTrajectories = 10^4;

exactMean = exp(lambda*T)*X0 + (c/lambda)*(exp(lambda*T)-1);

%% Errors

DeltaT_min = DeltaTs(1)/8;
nSteps_min = round(T/DeltaT_min);

dW = sqrt(DeltaT_min)*randn(nTrajectories, nSteps_min);
W = [zeros(nTrajectories, 1), cumsum(dW, 2)];

weakError_MT = nan(1, length(DeltaTs));
weakError_MTDF = nan(1, length(DeltaTs));

for i = 1:length(DeltaTs)

    h = DeltaTs(i);
    N = round(T/h);
    ratio = round(h/DeltaT_min);

    dW_num = W(:, 1+ratio:ratio:end) - W(:, 1:ratio:end-ratio);

    %% Milstein-Talay scheme

    X_MT = X0*ones(nTrajectories, 1);

    eta = randn(nTrajectories, N);

    for n = 1:N

        dWn = dW_num(:, n);

        I11 = 0.5*(dWn.^2 - h);
        I10 = 0.5*h*dWn + sqrt(h^3/12)*eta(:, n);
        I01 = 0.5*h*dWn - sqrt(h^3/12)*eta(:, n);

        fX = lambda*X_MT + c;
        gX = mu*X_MT;

        X_MT = X_MT ...
            + fX*h ...
            + gX.*dWn ...
            + mu*gX.*I11 ...
            + lambda*fX*(h^2/2) ...
            + lambda*gX.*I10 ...
            + mu*fX.*I01;

    end

    %% Derivative-free Milstein-Talay scheme

    X_MTDF = X0*ones(nTrajectories, 1);

    rn = randi(6, nTrajectories, N);
    xi = sqrt(3)*(rn == 5) - sqrt(3)*(rn == 6);
    chi = sqrt(h)*xi;

    for n = 1:N

        chin = chi(:, n);

        fX = lambda*X_MTDF + c;
        gX = mu*X_MTDF;

        Z1  = X_MTDF + fX*h + gX.*chin;
        Z2p = X_MTDF + fX*h + gX*sqrt(h);
        Z2m = X_MTDF + fX*h - gX*sqrt(h);

        fZ1  = lambda*Z1 + c;
        gZ2p = mu*Z2p;
        gZ2m = mu*Z2m;

        X_MTDF = X_MTDF ...
            + 0.5*(fZ1 + fX)*h ...
            + 0.25*(gZ2p + gZ2m + 2*gX).*chin ...
            + 0.25*(gZ2p - gZ2m).*(chin.^2 - h)/sqrt(h);

    end

    weakError_MT(i) = abs(mean(X_MT) - exactMean);
    weakError_MTDF(i) = abs(mean(X_MTDF) - exactMean);

end

%% Figures

figure;
loglog(DeltaTs, weakError_MT, 's:', 'Linewidth', 2);
hold on;
loglog(DeltaTs, weakError_MTDF, 's:', 'Linewidth', 2);
loglog(DeltaTs, DeltaTs.^2, '--', 'Linewidth', 2);

xlabel('{\Delta}t', 'Fontsize', 20);
legend('Milstein-Talay', 'Derivative free', 'Order 2', ...
       'Location', 'best', 'Fontsize', 20);
set(gca, 'FontSize', 20);

saveas(gcf, 'figures/exercise3_affine.png');