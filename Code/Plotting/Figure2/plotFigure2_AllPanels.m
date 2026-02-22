function plotSFigure9_AllPanels(vgatFlag)
%PLOTALLPANELS Summary of this function goes here
%   Detailed explanation goes here

if nargin < 1
    vgatFlag = false;
end

figure('Position',[227 66 1181 863]);
datadir = getpref('Ding2025','Data');


filedir = fullfile(datadir,'SupplementalFigure9');
if vgatFlag
    filedir = fullfile(datadir,'Figure5');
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
folderName = 'Figures/Figure2';
if vgatFlag
    figName='Fig5_allPanels';
    folderName = 'Figures/Figure5';
end

% saveas(gcf,fullfile(folderName,figName),'svg')

end

