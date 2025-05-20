function plotFigure7_SingleNeuronSVM
% plotFigure5_SingleNeuronSVM
% 


%%
PV = 1:4;
SOM = 5:8;
VIP = 9:20;


load('Figure5_svm_avx_reg.mat')
%% Plotting
figure('position',[636   118   580   807]);

for ii = 1:length(PV)
    mean_corr_sr(ii,:) = mean(svm_perf{PV(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{PV(ii),5}.test_corr*100);
end

subplot(3,2,3)
hold on;

bar([mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],'FaceColor',[4 178 178]/255);
errorbar([1,2],[mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],...
    [std(mean_corr_sr(:,1))/sqrt(size(mean_corr_sr,1)) std(mean_corr_rr(:,1))/sqrt(size(mean_corr_rr,1))],'k.')


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5D')

% SOM
clear mean_corr_sr mean_corr_rr
for ii = 1:length(SOM)
    mean_corr_sr(ii,:) = mean(svm_perf{SOM(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{SOM(ii),5}.test_corr*100);
end

subplot(3,2,5)
hold on;
bar([mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],'FaceColor',[4 178 178]/255);
errorbar([1,2],[mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],...
    [std(mean_corr_sr(:,1))/sqrt(size(mean_corr_sr,1)) std(mean_corr_rr(:,1))/sqrt(size(mean_corr_rr,1))],'k.')


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5D')
% VIP
clear mean_corr_sr mean_corr_rr
for ii = 1:length(VIP)
    mean_corr_sr(ii,:) = mean(svm_perf{VIP(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{VIP(ii),5}.test_corr*100);
end

subplot(3,2,1)
hold on;
bar([mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],'FaceColor',[4 178 178]/255);
errorbar([1,2],[mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],...
    [std(mean_corr_sr(:,1))/sqrt(size(mean_corr_sr,1)) std(mean_corr_rr(:,1))/sqrt(size(mean_corr_rr,1))],'k.')


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5D')

%%
load('Figure5_svm_avx_rnd.mat')
%% Plotting
for ii = 1:length(PV)
    mean_corr_sr(ii,:) = mean(svm_perf{PV(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{PV(ii),5}.test_corr*100);
end

subplot(3,2,4)
hold on;

bar([mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],'FaceColor',[164 83 160]/255);
errorbar([1,2],[mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],...
    [std(mean_corr_sr(:,1))/sqrt(size(mean_corr_sr,1)) std(mean_corr_rr(:,1))/sqrt(size(mean_corr_rr,1))],'k.')


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5D')

% SOM
clear mean_corr_sr mean_corr_rr
for ii = 1:length(SOM)
    mean_corr_sr(ii,:) = mean(svm_perf{SOM(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{SOM(ii),5}.test_corr*100);
end

subplot(3,2,6)
hold on;
bar([mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],'FaceColor',[164 83 160]/255);
errorbar([1,2],[mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],...
    [std(mean_corr_sr(:,1))/sqrt(size(mean_corr_sr,1)) std(mean_corr_rr(:,1))/sqrt(size(mean_corr_rr,1))],'k.')


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5D')
% VIP
clear mean_corr_sr mean_corr_rr
for ii = 1:length(VIP)
    mean_corr_sr(ii,:) = mean(svm_perf{VIP(ii),4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{VIP(ii),5}.test_corr*100);
end

subplot(3,2,2)
hold on;
bar([mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],'FaceColor',[164 83 160]/255);
errorbar([1,2],[mean(mean_corr_sr(:,1)) mean(mean_corr_rr(:,1))],...
    [std(mean_corr_sr(:,1))/sqrt(size(mean_corr_sr,1)) std(mean_corr_rr(:,1))/sqrt(size(mean_corr_rr,1))],'k.')


xlabel('# Neurons')
ylabel('% Correct')
formatFigs('5D')

%% Save fig
figName='Fig5_PanelSingleFigures';
folderName = 'figures/figure5';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

