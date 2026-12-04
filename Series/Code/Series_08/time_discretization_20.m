clear; clc; close all;

rng(501230);

T = 1;
M = 5000;

Nref = 2^13;
href = T/Nref;

Ns = 2.^(4:9);

tol = 1e-12;
maxit = 50;

dWref = sqrt(href)*randn(M,Nref);

Xref = ones(M,1);

for n = 1:Nref

    dW = dWref(:,n);

    Xref = Xref ...
        - href*Xref.^5./(1+href*abs(Xref).^5) ...
        + Xref.*dW ...
        + 0.5*Xref.*(dW.^2-href);

end

err_IE = zeros(size(Ns));
err_TE = zeros(size(Ns));
err_TM = zeros(size(Ns));

for j = 1:length(Ns)

    N = Ns(j);
    h = T/N;
    R = Nref/N;

    YIE = ones(M,1);
    YTE = ones(M,1);
    YTM = ones(M,1);

    for n = 1:N

        idx = (n-1)*R+1:n*R;
        dW = sum(dWref(:,idx),2);

        v = YIE + YIE.*dW;
        x = v;

        for q = 1:maxit

            F  = x + h*x.^5 - v;
            dF = 1 + 5*h*x.^4;

            dx = F./dF;
            x  = x - dx;

            if max(abs(dx)) < tol
                break
            end

        end

        YIE = x;

        YTE = YTE ...
            - h*YTE.^5./(1+h*abs(YTE).^5) ...
            + YTE.*dW;

        YTM = YTM ...
            - h*YTM.^5./(1+h*abs(YTM).^5) ...
            + YTM.*dW ...
            + 0.5*YTM.*(dW.^2-h);

    end

    err_IE(j) = sqrt(mean((Xref-YIE).^2));
    err_TE(j) = sqrt(mean((Xref-YTE).^2));
    err_TM(j) = sqrt(mean((Xref-YTM).^2));

    fprintf('N = %5d, h = %.5e, IE = %.5e, TE = %.5e, TM = %.5e\n', ...
        N,h,err_IE(j),err_TE(j),err_TM(j));

end

hvals = T./Ns;

p_IE = polyfit(log(hvals),log(err_IE),1);
p_TE = polyfit(log(hvals),log(err_TE),1);
p_TM = polyfit(log(hvals),log(err_TM),1);

fprintf('\nObserved rates:\n');
fprintf('Implicit Euler  = %.3f\n',p_IE(1));
fprintf('Tamed Euler     = %.3f\n',p_TE(1));
fprintf('Tamed Milstein  = %.3f\n',p_TM(1));

ref_IE = err_IE(1)*(hvals/hvals(1)).^0.5;
ref_TE = err_TE(1)*(hvals/hvals(1)).^0.5;
ref_TM = err_TM(1)*(hvals/hvals(1));

figure;
loglog(hvals,err_IE,'ko-','LineWidth',2,'MarkerSize',7);
hold on
loglog(hvals,err_TE,'bs-','LineWidth',2,'MarkerSize',7);
loglog(hvals,err_TM,'rd-','LineWidth',2,'MarkerSize',7);

loglog(hvals,ref_IE,'k--','LineWidth',1.5);
loglog(hvals,ref_TE,'b--','LineWidth',1.5);
loglog(hvals,ref_TM,'r--','LineWidth',1.5);
hold off

grid on;
xlabel('\Delta t','Interpreter','tex','FontSize',20);
ylabel('Root mean-square error','Interpreter','tex','FontSize',20);

legend( ...
    sprintf('Implicit Euler, rate %.2f',p_IE(1)), ...
    sprintf('Tamed Euler, rate %.2f',p_TE(1)), ...
    sprintf('Tamed Milstein, rate %.2f',p_TM(1)), ...
    '(\Delta t)^{1/2}', '(\Delta t)^{1/2}', '\Delta t', ...
    'Location','SouthEast');

title('Implicit Euler, tamed Euler and tamed Milstein methods','Interpreter','tex','FontSize',20);
set(gca,'FontSize',20);

thisfile = mfilename('fullpath');

if isempty(thisfile)
    thisdir = fullfile(pwd,'code','time_discretization_20');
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

figpath = fullfile(figdir,'tamed_methods_x5_rmse.png');

print(gcf,figpath,'-dpng','-r300');

fprintf('\nFigure saved in:\n%s\n',figpath);