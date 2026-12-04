clear;
close all;
clc;

rng(12345)

levels = [4 6 8 10 12 14 16];
T = 1;
pFine = max(levels);
Nfine = 2^pFine;
dtFine = T / Nfine;

dBfine = sqrt(dtFine) * randn(Nfine,1);

singlePathResults = zeros(numel(levels),3);
for i = 1:numel(levels)
    p = levels(i);
    N = 2^p;
    dt = T / N;
    block = Nfine / N;
    dB = sum(reshape(dBfine, block, N), 1)';
    V2 = sum(dB.^2);
    V1 = sum(abs(dB));
    singlePathResults(i,:) = [dt, V2, V1];
end

disp('Single path results: [dt, V2(1), V1(1)]')
disp(singlePathResults)

dt_vals = singlePathResults(:,1);
V2_vals = singlePathResults(:,2);
V1_vals = singlePathResults(:,3);

figure;
plot(dt_vals, V2_vals, '-o','LineWidth',1.5); hold on;
yline(T,'--','LineWidth',1.5);
set(gca,'XDir','reverse');
xlabel('\Delta t');
ylabel('V^2_{0,t}(B,\Delta t)');
title('Quadratic variation: V^2_{0,t}(B,\Delta t)','Fontsize',20);
legend('V^2_{0,t}(B,\Delta t)','t','Location','best','Fontsize',15);
grid on;
saveas(gcf,'figures/exercise1_quadratic_variation.png');

figure;
loglog(dt_vals, V1_vals, '-o','LineWidth',1.5); hold on;
set(gca,'XDir','reverse');
xlabel('\Delta t');
ylabel('V^1_{0,t}(B,\Delta t)');
title('First variation: V^1_{0,t}(B,\Delta t)','Fontsize',20);
legend('V^1_{0,t}(B,\Delta t)','Location','best','Fontsize',15);
grid on;
saveas(gcf,'figures/exercise1_first_variation.png');