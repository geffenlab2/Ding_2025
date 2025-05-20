function plotPanelsForLaserGroup_minusSR(filename,panels,dim,legendFlag,thisYLim)
% plotPanelsForLaserGroup(filename,panels,dim,legendFlag)
%   Detailed explanation goes here

load(filename)
%% Plot population mean trace
subplot(dim(1),dim(2),panels(1));
hold on;

shadedErrorBar((-9:36)/30,resp(:,1:46),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[140 140 140]/255});
shadedErrorBar((-9:36)/30,respReg(:,1:46),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[4 178 178]/255});
shadedErrorBar((-9:36)/30,respRnd(:,1:46),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color', [164 83 160]/255});

xline(0,'k-')
xline(0.3,'k-')
xlim([-0.3 1.2])
ylim(thisYLim)

title('Abs vals')
title(['n = ' num2str(size(resp,1))], 'Interpreter', 'none')
xlabel('Time (s)')
ylabel('z-score DF/F')
formatFigs('4')

%% Plot population mean trace
subplot(dim(1),dim(2),panels(2));
hold on;

shadedErrorBar((-9:36)/30,respLaser(:,1:46),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'--','Color',[140 140 140]/255});
shadedErrorBar((-9:36)/30,respRegLaser(:,1:46),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'--','Color',[4 178 178]/255});
shadedErrorBar((-9:36)/30,respRndLaser(:,1:46),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'--','Color', [164 83 160]/255});

xline(0,'k-')
xline(0.3,'k-')
xlim([-0.3 1.2])
ylim(thisYLim)

xlabel('Time (s)')
ylabel('z-score DF/F')
formatFigs('4')


%% Bargraphs for mean resp
x = 9:17;
meanData = [mean(resp(:,x),2) mean(respReg(:,x),2) mean(respRnd(:,x),2) mean(respLaser(:,x),2) mean(respRegLaser(:,x),2) mean(respRndLaser(:,x),2)];

mData = mean(meanData);
sData = std(meanData)./sqrt(size(meanData,1));

subplot(dim(1),dim(2),panels(3));
hold on;

% bar(1:length(mData),mData)
bar(1,mData(1),'FaceColor',[140 140 140]/255)
bar(2,mData(2),'FaceColor',[4 178 178]/255)
bar(3,mData(3),'FaceColor',[164 83 160]/255)
bar(4,mData(4),'FaceColor',[140 140 140]/255)
bar(5,mData(5),'FaceColor',[4 178 178]/255)
bar(6,mData(6),'FaceColor',[164 83 160]/255)
errorbar(1:length(mData),mData,sData,'k.');

ylabel('z-score DF/F')
xlabel('Condition')

ylim(thisYLim)

set(gca,'XTick',1:6,'XTickLabel',{'SR' 'REG' 'RND' 'SR Laser' 'REG Laser' 'RND Laser'})
formatFigs('4')

%% Scatter plot of REG/RND laser effect
subplot(dim(1),dim(2),panels(4));
hold on;

laserEffect = [meanData(:,5)-meanData(:,2),meanData(:,6)-meanData(:,3)];

laserEffectM = mean(laserEffect);
laserEffectS = std(laserEffect)./sqrt(size(laserEffect,1));

bar(1,laserEffectM(1),'FaceColor',[4 178 178]/255)
bar(2,laserEffectM(2),'FaceColor',[164 83 160]/255)
errorbar(1:length(laserEffectM),laserEffectM,laserEffectS,'k.');

[~,p] = ttest(meanData(:,6)-meanData(:,3),meanData(:,5)-meanData(:,2));
xlim([0 3])

title('light - no light')
ylabel('z-score DF/F')
xlabel('Condition')
set(gca, 'XTickLabel', {'' 'REG' 'RND' ''})
formatFigs('4')

%% Scatter plot REG/RND diff with & w/o laser
subplot(dim(1),dim(2),panels(5));
hold on;


contextEffect = [meanData(:,2)-meanData(:,3),meanData(:,5)-meanData(:,6)];

contextEffectM = mean(contextEffect);
contextEffectS = std(contextEffect)./sqrt(size(contextEffect,1));

bar(1,contextEffectM(1),'FaceColor',[4 178 178]/255)
bar(2,contextEffectM(2),'FaceColor',[164 83 160]/255)
errorbar(1:length(contextEffectM),contextEffectM,contextEffectS,'k.');

xlim([0 3])

title('REG - RND')
ylabel('z-score DF/F')
xlabel('Condition')
set(gca, 'XTickLabel', {'' 'no light' 'light' ''})
formatFigs('4')

%%
[~,p] = ttest(meanData(:,1),meanData(:,4));
end

