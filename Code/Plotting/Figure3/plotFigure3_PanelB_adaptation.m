function plotFigure3_PanelB_adaptation
%PLOTFIGURE3_PANELB_ADAPTATION Summary of this function goes here
%   Detailed explanation goes here

% figure('position',[680 378 1139 500]);
%% Example cell
subplot(2,3,1)
load('Figure3B_exampleCell.mat')
adaptFit = fitExponential(regResp);

x = 1:length(regResp);
xFine = 1:0.01:length(regResp);
yFine = feval(adaptFit,xFine);

hold on;
plot(x,regResp,'.');
plot(xFine,yFine,'k--');

xlabel('Novel Presentation Number')
ylabel('z-score DeltaF/F')
formatFigs

%% Example cell
subplot(2,3,4)
load('Figure3B_facilitation_example.mat')
[~,facilFit] = fitExponential(regResp);

x = 1:length(regResp);
xFine = 1:0.01:length(regResp);
yFine = feval(facilFit,xFine);

hold on;
plot(x,regResp,'.');
plot(xFine,yFine,'k--');

xlabel('Novel Presentation Number')
ylabel('z-score DeltaF/F')
formatFigs

%% Distribution of time constants

subplot(2,3,3)
load('Figure3_time_constants.mat')

mTau = [mean(regAdaptTau) mean(rndAdaptTau) mean(regFacilTau) mean(rndFacilTau)];
sTau = [std(regAdaptTau) std(rndAdaptTau) std(regFacilTau) std(rndFacilTau)]./sqrt([length(regAdaptTau) length(rndAdaptTau) length(regFacilTau) length(rndFacilTau)]);

hold on;
bar(1,mTau(1),'FaceColor',[4 178 178]/255); 
bar(2,mTau(2),'FaceColor',[164 83 160]/255);
errorbar(1:2,mTau(1:2),sTau(1:2),'k.');

xlim([0 3])

xlabel('Condition')
ylabel('Time Constant (# Presentation)')
set(gca,'XTick',1:2,'XTickLabel',{'REG Adapt','RND Adapt'})
formatFigs

%%

subplot(2,3,6)

hold on;
bar(1,mTau(3),'FaceColor',[4 178 178]/255);
bar(2,mTau(4),'FaceColor',[164 83 160]/255);
errorbar(1:2,mTau(3:4),sTau(3:4),'k.');

xlim([0 3])

xlabel('Condition')
ylabel('Time Constant (# Presentation)')
set(gca,'XTick',1:2,'XTickLabel',{'REG Facil','RND Facil'})
formatFigs


%% Save
% figName='Fig3_PanelB';
% folderName = 'figures/figure3';
% saveas(gcf,fullfile(folderName,figName),'svg')


end

