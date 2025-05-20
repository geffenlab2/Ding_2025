function plotFigure8_PanelB
% plotFigure8_PanelB
%   Detailed explanation goes here
%%
filename = 'Figure5_svm_avx.mat';
load(filename)
for ii = 1:20
    mean_corr_sr(ii,:) = mean(svm_perf{ii,2}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{ii,4}.test_corr*100);
end

%%
filename = 'Figure5_svm_avx_reg.mat';
load(filename)
for ii = 1:20
    mean_corr_reg(ii,:) = mean(svm_perf{ii,4}.test_corr*100);
end

%%
filename = 'Figure5_svm_avx_rnd.mat';
load(filename)
for ii = 1:20
    mean_corr_rnd(ii,:) = mean(svm_perf{ii,4}.test_corr*100);
end



%%
figure; hold on;

errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_sr(:,1:6)),std(mean_corr_sr(:,1:6))/sqrt(size(mean_corr_sr,1)),'-')
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rr(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'-')
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_reg(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'-')
errorbar(svm_perf{ii,1}(1:6),mean(mean_corr_rnd(:,1:6)),std(mean_corr_rr(:,1:6))/sqrt(size(mean_corr_rr,1)),'-')

legend({'A/X' 'REG/RND' 'A/X REG' 'A/X RND'},'location','se')
xlabel('# Neurons')
ylabel('% Correct')

set(gca,'YTick',[40 60 80 100], 'XTick', [0 100 200])
formatFigs('5B')

%%
figName='Fig8_PanelB';
folderName = 'figures/figure8';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

