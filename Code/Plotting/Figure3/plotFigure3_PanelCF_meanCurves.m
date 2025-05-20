function plotFigure3_PanelCF_meanCurves
%PLOTFIGURE3_PANELD_MEANCURVES Summary of this function goes here
%   Detailed explanation goes here

load('Figure3_pop_adaptation_curves.mat');
%%

% figure;
subplot(2,3,2);
% subplot(1,2,1);
hold on;
x = 1:0.001:40;
s = 1:100:length(x);
shadedErrorBar(x(s),regAdaptCurves(:,s),...
    {@(x)mean(x),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[4 178 178]/255});

shadedErrorBar(x(s),rndAdaptCurves(:,s),...
    {@(x)mean(x),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color', [164 83 160]/255});

% plot(x,mean(regAdaptCurves),'b')
% plot(x,mean(rndAdaptCurves),'r')
% 
xlabel('Novel Presentation Number')
ylabel('z-score DeltaF/F')
formatFigs

subplot(2,3,5)
% subplot(1,2,2);
hold on;
shadedErrorBar(x(s),regFacilCurves(:,s),...
    {@(x)mean(x),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[4 178 178]/255});

shadedErrorBar(x(s),rndFacilCurves(:,s),...
    {@(x)mean(x),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color', [164 83 160]/255});

% plot(x,mean(regFacilCurves),'b')
% plot(x,mean(rndFacilCurves),'r')

ylim([-0.8 0.2]);

xlabel('Novel Presentation Number')
ylabel('z-score DeltaF/F')
formatFigs

%% Save
% figName='Fig3_PanelD';
% folderName = 'figures/figure3';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

