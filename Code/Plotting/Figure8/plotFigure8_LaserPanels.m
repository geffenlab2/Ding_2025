function plotFigure8_LaserPanels(filename,plotIdx)
% plotFigure8_LaserPanels(filename,plotIdx)
% 

%% Get colors for figures
switch plotIdx(1)
    case 2
        lineColor = [100 100 100]/255;
    case 3
        lineColor = [4 178 178]/255;
    case 4 
        lineColor = [164 83 160]/255;
end


%%

load(filename)
%%
PV = 1:4;
SOM = 5:8;
VIP = 9:20;

%% Plotting

for ii = 1:length(PV)
    mean_corr_sr(ii,:) = mean(svm_perf{PV(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{PV(ii),5}.test_corr*100);
end

subplot(3,5,plotIdx(2))
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-','Color',lineColor)
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'--','Color',lineColor)


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5B')

% SOM
clear mean_corr_sr mean_corr_rr
for ii = 1:length(SOM)
    mean_corr_sr(ii,:) = mean(svm_perf{SOM(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{SOM(ii),5}.test_corr*100);
end

subplot(3,5,plotIdx(3))
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-','Color',lineColor)
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'--','Color',lineColor)


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5B')
% VIP
clear mean_corr_sr mean_corr_rr
for ii = 1:length(VIP)
    mean_corr_sr(ii,:) = mean(svm_perf{VIP(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{VIP(ii),5}.test_corr*100);
end

subplot(3,5,plotIdx(1))
hold on;
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-','Color',lineColor)
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'--','Color',lineColor)


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5B')

%%
% figName='Fig5_PanelD';
% folderName = 'figures/figure5';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

