clear; clc; close all;

rng(501410);

T = 1;
d = 10;
M = 5000;

Nref = 2^13;
href = T/Nref;

Ns = 2.^(4:9);
R = Nref./Ns;

tol = 1e-12;
maxit = 50;

Xref = zeros(M,d);

YIE = zeros(M,d,length(Ns));
YTE = zeros(M,d,length(Ns));

dWc = zeros(M,d,length(Ns));

for n = 1:Nref

    dW = sqrt(href)*randn(M,d);

    mu = drift_langevin(Xref);
    nmu = sqrt(sum(mu.^2,2));

    Xref = Xref + href*mu./(1+href*nmu) + dW;

    for j = 1:length(Ns)

        dWc(:,:,j) = dWc(:,:,j) + dW;

        if mod(n,R(j)) == 0

            h = T/Ns(j);
            dWj = dWc(:,:,j);

            v = YIE(:,:,j) + dWj;
            vv = sum(v.^2,2);

            c = ones(M,1);

            for q = 1:maxit

                F  = h*vv.*c.^3 + (1-h)*c - 1;
                dF = 3*h*vv.*c.^2 + (1-h);

                dc = F./dF;
                c  = c - dc;

                if max(abs(dc)) < tol
                    break
                end

            end

            YIE(:,:,j) = c.*v;

            mu = drift_langevin(YTE(:,:,j));
            nmu = sqrt(sum(mu.^2,2));

            YTE(:,:,j) = YTE(:,:,j) + h*mu./(1+h*nmu) + dWj;

            dWc(:,:,j) = 0;

        end

    end

end

err_IE = zeros(size(Ns));
err_TE = zeros(size(Ns));

for j = 1:length(Ns)

    err_IE(j) = sqrt(mean(sum((Xref-YIE(:,:,j)).^2,2)));
    err_TE(j) = sqrt(mean(sum((Xref-YTE(:,:,j)).^2,2)));

    fprintf('N = %5d, h = %.5e, IE = %.5e, TE = %.5e\n', ...
        Ns(j),T/Ns(j),err_IE(j),err_TE(j));

end

hvals = T./Ns;

p_IE = polyfit(log(hvals),log(err_IE),1);
p_TE = polyfit(log(hvals),log(err_TE),1);

fprintf('\nObserved rates:\n');
fprintf('Implicit Euler  = %.3f\n',p_IE(1));
fprintf('Tamed Euler     = %.3f\n',p_TE(1));

ref1 = err_IE(1)*(hvals/hvals(1));

figure;
loglog(hvals,err_IE,'ko-','LineWidth',2,'MarkerSize',7);
hold on
loglog(hvals,err_TE,'bs-','LineWidth',2,'MarkerSize',7);
loglog(hvals,ref1,'k--','LineWidth',1.5);
hold off

grid on;
xlabel('\Delta t','Interpreter','tex','FontSize',20);
ylabel('Root mean-square error','Interpreter','tex','FontSize',20);

legend( ...
    sprintf('Implicit Euler, rate %.2f',p_IE(1)), ...
    sprintf('Tamed Euler, rate %.2f',p_TE(1)), ...
    '\Delta t', ...
    'Location','SouthEast');

title('Langevin equation','Interpreter','tex','FontSize',20);
set(gca,'FontSize',20);

thisfile = mfilename('fullpath');

if isempty(thisfile)
    thisdir = fullfile(pwd,'code','time_discretization_21');
else
    thisdir = fileparts(thisfile);
end

if ~isfolder(thisdir)
    mkdir(thisdir);
end

figdir = fullfile(thisdir,'figures');

if ~isfolder(figdir)
    mkdir(figdir);
end

figpath = fullfile(figdir,'langevin_tamed_methods_rmse.png');

print(gcf,figpath,'-dpng','-r300');

fprintf('\nFigure saved in:\n%s\n',figpath);

function mu = drift_langevin(x)

r2 = sum(x.^2,2);
mu = x - r2.*x;

end