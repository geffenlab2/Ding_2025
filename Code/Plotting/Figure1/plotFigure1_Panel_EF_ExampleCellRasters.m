function plotFigure1_Panel_EF_ExampleCellRasters(datafile)
%PLOTFIGURE4_EXAMPLECELL Summary of this function goes here
%   Detailed explanation goes here

load(datafile,'novReg','novRegLas','novRnd','novRndLas','tuneResp')

%%
bs = mean(novReg(:,1:9),2);
novReg = (novReg - mean(bs,'omitnan')) ./ std(bs,'omitnan');

bs = mean(novRegLas(:,1:9),2);
novRegLas = (novRegLas - mean(bs,'omitnan')) ./ std(bs,'omitnan');

bs = mean(novRnd(:,1:9),2);
novRnd = (novRnd - mean(bs,'omitnan')) ./ std(bs,'omitnan');

bs = mean(novRndLas(:,1:9),2);
novRndLas = (novRndLas - mean(bs,'omitnan')) ./ std(bs,'omitnan');

bs = mean(tuneResp(:,1:9),2);
tuneResp = (tuneResp - mean(bs,'omitnan')) ./ std(bs,'omitnan');

% Remove nans (motion corrected trials)
tuneResp(isnan(tuneResp(:,1)),:) = [];
novReg(isnan(novReg(:,1)),:) = [];
novRnd(isnan(novRnd(:,1)),:) = [];

figure('position',[670    84   552   880]); 
subplot(4,1,4)
hold on;

x = ((-10:36)+1)/30;
xRange = 1:46;
yRange = 1:25;
shadedErrorBar(x(xRange),novReg(yRange,xRange),{@(x)smoothdata(mean(x,'omitnan'),'gaussian',5),@(x)std(x,'omitnan')/sqrt(size(x,1))},'lineprops',{'Color',[4 178 178]/255});
% shadedErrorBar(x(xRange),novRegLas(:,xRange),{@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops','b--');
shadedErrorBar(x(xRange),novRnd(yRange,xRange),{@(x)smoothdata(mean(x,'omitnan'),'gaussian',5),@(x)std(x,'omitnan')/sqrt(size(x,1))},'lineprops',{'Color', [164 83 160]/255});
% shadedErrorBar(x(xRange),novRndLas(:,xRange),{@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops','r--');
shadedErrorBar(x(xRange),tuneResp(yRange,xRange),{@(x)smoothdata(mean(x,'omitnan'),'gaussian',5),@(x)std(x,'omitnan')/sqrt(size(x,1))},'lineprops',{'Color',[140 140 140]/255});

xline(0);
xline(0.3);
% xline(1.2);
xlim([min(x(xRange)) max(x(xRange))])
xlabel('Time (s)')
ylabel('z-score DF/F')

set(gca,'TickDir','out','linewidth',1,'XTick',[-0.3 0 0.3 0.6 0.9 1.2]);
formatFigs
% legend({'REG' 'REG Laser' 'RND' 'RND Laser' 'SR' });

%% Raster
% figure('position',[675   182   448   691]); 
% [novReg(yRange,xRange);novRnd(yRange,xRange);tuneResp(yRange,xRange)]

plotRaster(novReg(yRange,xRange),1);
plotRaster(novRnd(yRange,xRange),2);
plotRaster(tuneResp(yRange,xRange),3);
%% Raster Tune
% subplot(4,1,3)
% tuneResp(isnan(tuneResp(:,1)),:) = [];
% imagesc(tuneResp(yRange,xRange))
% hold on;
% xline(9.5)
% 
% box off
% 
% ylabel('Trial Number')
% xlabel('Time (s)')
% 
% % colorbar
% clim([-10 15]);
% 
% % set(gca,'TickLength',[0 0])
% set(gca,'TickDir','out')
% set(gca,'XTick',9.5,'XTickLabel',0)
% formatFigs
end

function plotRaster(raster,figNum)

subplot(4,1,figNum)

imagesc(raster)
hold on;
% yline(size(novReg,1)+0.5)
% yline(max(yRange)+0.5)
% yline(2*max(yRange)+0.5)
xline(9.5)
xlim([0.5 45.5])

box off

ylabel('Trial Number')
xlabel('Time (s)')

colorbar
clim([-10 15]);

% set(gca,'TickLength',[0 0])
set(gca,'TickDir','out')
set(gca,'XTick',(0:5)*9 + 0.5,'XTickLabel',[-0.3 0 0.3 0.6 0.9 1.2])
formatFigs

end