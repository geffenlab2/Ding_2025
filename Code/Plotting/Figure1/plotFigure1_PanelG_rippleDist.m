function plotFigure1_PanelG_rippleDist
% plotFigure1_PanelF_rippleDist
% 
% Plot a bar graph of # number of neurons with a sound response 
%%
load('Figure1_tuningdata.mat');

%%
allTune = vertcat(alldata{:,1});
allTune = [allTune(:).pvals]';

SR = allTune<0.05/8;
SR_count = sum(SR,2);

figure('position',[359 542 1457 326]);
subplot(1,3,1);
histogram(SR_count(SR_count>0))
xlabel('n ripples')
ylabel('n cells')
formatFigs

%%
subplot(1,3,2);
SR_bar = sum(SR);
bar(SR_bar)

xlabel('Ripple Identity')
ylabel('n cells')
set(gca,'XTickLabel',{'A' 'B' 'C' 'D' 'X' 'Y' 'Z' 'W'})
formatFigs

%%
subplot(1,3,3);
z = vertcat(alldata{:,1});
zz = arrayfun(@(X)table2array(mean(X.data,'omitnan')),z,'UniformOutput',0);
zzz = cell2mat(zz);
zrespdir = zzz.*SR;
zrespdir(zrespdir==0)=nan;
zrespdir = mean(zrespdir,2,'omitnan');

norespidx = all(SR==0,2);
zrespdir(norespidx) = [];

histogram(zrespdir);
xlabel('n Cells')
ylabel('DF/F')
formatFigs

%%
figName='Fig1_PanelG';
folderName = 'figures/figure1';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

