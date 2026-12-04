% weak_order_fk_ou_reaction_forcing.m
clear; clc; close all;

% Parameters
T     = 1;
t0    = 0;
x0    = 1;

theta = 2;
mu    = 0.5;
sigma = 0.3;

% Time steps
kvals = 2:10;
dt    = 2.^(-kvals);

% Monte Carlo samples
M = 2e5;

rng(1);

 
f = @(time,x) exp(T-time) .* ...
    ( (1 + 2*theta + cos(x).^2).*x.^2 ...
      - 2*theta*mu*x ...
      - sigma^2 );

 
u_exact = exp(T-t0)*x0^2;

err = zeros(size(dt));
se  = zeros(size(dt));
uMC = zeros(size(dt));

for j = 1:length(dt)

    h = dt(j);
    N = round((T-t0)/h);

    X = x0*ones(M,1);
    Y = ones(M,1);
    Z = zeros(M,1);

    for n = 0:N-1

        tn = t0 + n*h;
        dW = sqrt(h)*randn(M,1);

        Xold = X;
        Yold = Y;

        X = Xold + theta*(mu - Xold)*h + sigma*dW;
        Y = Yold - cos(Xold).^2 .* Yold*h;
        Z = Z + f(tn,Xold).*Yold*h;

    end

    Q = X.^2 .* Y + Z;

    uMC(j) = mean(Q);
    se(j)  = std(Q)/sqrt(M);
    err(j) = abs(uMC(j) - u_exact);

    fprintf('dt = %.5e, u_MC = %.8f, error = %.5e, SE = %.5e\n', ...
        h, uMC(j), err(j), se(j));

end
 
ref = err( 1 ) * ( dt / dt( 1 ) );

figure;
loglog(dt, err, 'o-', 'LineWidth', 1.5, 'MarkerSize', 7);
hold on;
 
loglog(dt, ref, 'k--', 'LineWidth', 1.5);
grid on;

xlabel('\Delta t');
ylabel('error');
legend('weak error', ...
       'reference slope 1', 'Location', 'SouthEast');
 
% Optional: save figure
 set(gca,'FontSize',20);

saveas(gcf, 'figures/td17_reaction_forcing.png');