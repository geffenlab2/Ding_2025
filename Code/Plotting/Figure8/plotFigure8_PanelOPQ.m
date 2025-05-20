function plotFigure8_PanelOPQ
%PLOTFIGURE5_SVMPOPDIFF Summary of this function goes here
%   Detailed explanation goes here

%%
PV = 1:4;
SOM = 5:8;
VIP = 9:20;

%%

load("Figure5_svm_avx_reg.mat");

for ii = 1:length(PV)
    mean_diff_reg(ii,:) = mean(svm_perf{PV(ii),5}.test_corr*100) - mean(svm_perf{PV(ii),4}.test_corr*100);
end

load("Figure5_svm_avx_rnd.mat");

for ii = 1:length(PV)
    mean_diff_rnd(ii,:) = mean(svm_perf{PV(ii),5}.test_corr*100) - mean(svm_perf{PV(ii),4}.test_corr*100);
end


subplot(3,5,10)
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_diff_reg(:,1:6)),std(mean_diff_reg(:,1:6))/sqrt(size(mean_diff_reg,1)),'--','Color',[4 178 178]/255)
errorbar(svm_perf{ii,1}(1:6),mean(mean_diff_rnd(:,1:6)),std(mean_diff_rnd(:,1:6))/sqrt(size(mean_diff_rnd,1)),'--','Color',[164 83 160]/255)



xlabel('# Neurons')
ylabel('% Correct')
formatFigs
%%

load("Figure5_svm_avx_reg.mat");
clear mean_diff_reg mean_diff_rnd
for ii = 1:length(SOM)
    mean_diff_reg(ii,:) = mean(svm_perf{SOM(ii),5}.test_corr*100) - mean(svm_perf{SOM(ii),4}.test_corr*100);
end

load("Figure5_svm_avx_rnd.mat");

for ii = 1:length(SOM)
    mean_diff_rnd(ii,:) = mean(svm_perf{SOM(ii),5}.test_corr*100) - mean(svm_perf{SOM(ii),4}.test_corr*100);
end


subplot(3,5,15)
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_diff_reg(:,1:6)),std(mean_diff_reg(:,1:6))/sqrt(size(mean_diff_reg,1)),'--','Color',[4 178 178]/255)
errorbar(svm_perf{ii,1}(1:6),mean(mean_diff_rnd(:,1:6)),std(mean_diff_rnd(:,1:6))/sqrt(size(mean_diff_rnd,1)),'--','Color',[164 83 160]/255)



xlabel('# Neurons')
ylabel('% Correct')
formatFigs
%%

load("Figure5_svm_avx_reg.mat");
clear mean_diff_reg mean_diff_rnd
for ii = 1:length(VIP)
    mean_diff_reg(ii,:) = mean(svm_perf{VIP(ii),5}.test_corr*100) - mean(svm_perf{VIP(ii),4}.test_corr*100);
end

load("Figure5_svm_avx_rnd.mat");

for ii = 1:length(VIP)
    mean_diff_rnd(ii,:) = mean(svm_perf{VIP(ii),5}.test_corr*100) - mean(svm_perf{VIP(ii),4}.test_corr*100);
end


subplot(3,5,5)
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_diff_reg(:,1:6)),std(mean_diff_reg(:,1:6))/sqrt(size(mean_diff_reg,1)),'--','Color',[4 178 178]/255)
errorbar(svm_perf{ii,1}(1:6),mean(mean_diff_rnd(:,1:6)),std(mean_diff_rnd(:,1:6))/sqrt(size(mean_diff_rnd,1)),'--','Color',[164 83 160]/255)



xlabel('# Neurons')
ylabel('% Correct')
formatFigs
end

