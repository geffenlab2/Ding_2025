function plotFigure1_PanelB_2PImage
%PLOTFIGURE1_PANELB_2PIMAGE Summary of this function goes here
%   Detailed explanation goes here

load('Figure1_2PExample.mat')

%%
figure('position',[680 67 748 811]);
subplot(3,2,1:4)
imagesc(spatialInfo.im)

hold on;
for ii = 1:length(spatialInfo.ROIs)
    plot(spatialInfo.ROIs{ii}(:,2),spatialInfo.ROIs{ii}(:,1),'r');

end

scalebarlength = 50/exptInfo.recInfo.micronsPerPixel(1);
plot([50 50+scalebarlength],[400 400],'w-');

colormap('gray')
axis off
formatFigs

subplot(3,2,[5 6])
for ii = 1:5
hold on;
plot(smoothdata(exampleTraces(ii,(1:2000)+4000)-mean(exampleTraces(ii,(1:2000))),'gaussian',5)+2500*ii);
end

% Plot novel events
eventoff = events.eventsOff(2:end);
eventstart = events.eventsOn;
eventoff(eventstart<4000) = [];
eventstart(eventstart<4000) = [];
eventoff(eventstart>6000) = [];
eventstart(eventstart>6000) = [];
z = eventoff-eventstart;
x = find(z==3);
eventstart = eventstart-4000;
for ii = 1:length(x)
    xRect = [eventstart(x(ii)), eventstart(x(ii))+36, eventstart(x(ii))+36, eventstart(x(ii))];
    yRect = [1600 1600 15000 15000];
    patch(xRect, yRect,[4 178 178]/255,...
        'EdgeColor','none',...
        'FaceAlpha',0.3);
end

% Plot all blocks as line overhead
firstevents = eventstart(1:4:end);
for ii = 1:length(firstevents)
    plot(firstevents(ii) + [0 36], [15500 15500], 'k-')
end

% 2 second scale bar
plot([0 60],[1500 1500],'k')
xlim([0 2000])
axis off
formatFigs
%%
figName='Fig1_2PExample';
folderName = 'figures/figure1';
% saveas(gcf,fullfile(folderName,figName),'svg')


end

