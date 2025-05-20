function plotFigure6_AllPanels
% plotFigure6_AllPanels
%   Detailed explanation goes here

%%
figure('Position',[227          66        1627         903]);
filenames = {'Figure4_VIP_all_laser.mat','Figure4_PV_all_laser.mat','Figure4_SOM_all_laser.mat'}';

n = length(filenames);
dim = [n, 5];
basePanelVec = [1 2 3 4 5];
ylimList = {[-0.7,1] [-0.5,0.7] [-0.5, 1]};

for ii = 1:n
    plotPanelsForLaserGroup_minusSR(filenames{ii},basePanelVec+(ii-1)*5,dim,ii==n,ylimList{ii})
end

%%
figName='Fig6_AllPanels';
folderName = 'Figures/Figure6';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

