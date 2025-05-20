function plotFigure3_AllPanels
%PLOTFIGURE3_ALLPANELS Summary of this function goes here
%   Detailed explanation goes here


figure('position',[497 69 1394 864]);

plotFigure3_PanelB_adaptation;
plotFigure3_PanelD_meanCurves;

%%
figName='Fig3_AllPanels';
folderName = 'figures/figure3';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

