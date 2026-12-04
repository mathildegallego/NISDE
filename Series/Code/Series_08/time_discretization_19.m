clear; clc; close all;

rng(500);

T = 10;
M = 1e4;
Ns = 1:53;

moments = zeros(size(Ns));

for k = 1:length(Ns)

    N = Ns(k);
    dt = T/N;

    Y = zeros(M,1);

    for n = 1:N

        dW = sqrt(dt)*randn(M,1);

        Y = Y ...
            - 10*sign(Y).*abs(Y).^1.1*dt ...
            + 4*dW;

    end

    moments(k) = mean(abs(Y));

    fprintf('N = %2d, E[|Y_N|] = %.5e\n',N,moments(k));

end

figure;
semilogy(Ns,moments,'bo-','LineWidth',2,'MarkerSize',7);

grid on;
xlabel('N','Interpreter','tex','FontSize',20);
ylabel('E[|Y_N|]','Interpreter','tex','FontSize',20);

title('Divergence of Euler-Maruyama','Interpreter','tex','FontSize',20);
set(gca,'FontSize',20);

figdir = fullfile(pwd,'figures');

if ~isfolder(figdir)
    mkdir(figdir);
end

figpath = fullfile(figdir,'euler_maruyama_superlinear_divergence.png');

print(gcf,figpath,'-dpng','-r300');

fprintf('\nFigure saved in:\n%s\n',figpath);

fprintf('\nSelected values:\n');
for N = 48:53
    idx = find(Ns == N);
    fprintf('N = %2d, E[|Y_N|] = %.5e\n',N,moments(idx));
end