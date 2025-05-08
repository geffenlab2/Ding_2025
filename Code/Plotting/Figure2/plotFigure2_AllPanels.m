function plotFigure2_AllPanels(vgatFlag)
%PLOTALLPANELS Summary of this function goes here
%   Detailed explanation goes here

if nargin < 1
    vgatFlag = false;
end

figure('Position',[227 66 1181 863]);
datadir = getpref('Ding2025','Data');


filedir = fullfile(datadir,'Figure2');
if vgatFlag
    filedir = 'data/figure2_VGAT';
end

filenames = dir(filedir);
filenames(1:2) = [];
if ~vgatFlag
filenames(2) = [];
else
filenames(1) = [];  
end
filenames = {filenames.name}';

n = length(filenames);
dim = [n,4];
basePanelVec = [1 2 3 4];

for ii = 1:n
    plotPanelsForOneGroup(fullfile(filedir,filenames{ii}),basePanelVec+(ii-1)*4,dim,false,ii==1)
end

%%
figName='Fig2_allPanels';
if vgatFlag
    figName='Fig2_allPanels_VGAT';
end
folderName = 'figures/figure2';
% saveas(gcf,fullfile(folderName,figName),'svg')

end

