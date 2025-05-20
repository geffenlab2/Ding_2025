function plotFigure8_PanelCDE(filename)
%PLOTFIGURE5_PANELB_SRLASER Summary of this function goes here
%   Detailed explanation goes here

load(filename)
%%
PV = 1:4;
SOM = 5:8;
VIP = 9:20;

%% Plotting

for ii = 1:length(PV)
    mean_corr_sr(ii,:) = mean(svm_perf{PV(ii),2}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{PV(ii),3}.test_corr*100);
end

subplot(3,5,6)
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-','Color',[175 175 175]/255)
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'--','Color',[175 175 175]/255)


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5B')

% SOM
clear mean_corr_sr mean_corr_rr
for ii = 1:length(SOM)
    mean_corr_sr(ii,:) = mean(svm_perf{SOM(ii),2}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{SOM(ii),3}.test_corr*100);
end

subplot(3,5,11)
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-','Color',[175 175 175]/255)
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'--','Color',[175 175 175]/255)


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5B')
% VIP
clear mean_corr_sr mean_corr_rr
for ii = 1:length(VIP)
    mean_corr_sr(ii,:) = mean(svm_perf{VIP(ii),2}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{VIP(ii),3}.test_corr*100);
end

subplot(3,5,1)
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-','Color',[175 175 175]/255)
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'--','Color',[175 175 175]/255)


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5B')

%%
% figName='Fig5_PanelB';
% folderName = 'figures/figure5';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

