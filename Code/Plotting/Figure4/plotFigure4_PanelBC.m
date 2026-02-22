function plotFigure4_PanelBC
% plotFigure4_PanelBC
% 
% Plots example cell panels for figure 4. This was cell 8 from the NV125
% recording.


load('Figure4_exampleSpikes','novRnd','novReg','tuneResp');
figure('position',[214         231        1061         613]);


subplot(2,2,1);
hold on;
for jj = 1:size(novRnd,1)
    spikeBin = find(novRnd(jj,:));
    plot(spikeBin*.005-.3,zeros(size(spikeBin))+jj*0.1,'k.');
end

for jj = 1:size(novReg,1)
    spikeBin = find(novReg(jj,:));
    plot(spikeBin*.005-.3,zeros(size(spikeBin))+(jj+size(novRnd,1))*0.1,'k.');
end
yline(6)

xline([0 .3 .6 .9],'--')
xline(1.2)
xlim([0 320*.005]-0.3)


xlabel('Time (s)')
ylabel('Trials')
set(gca,'XTick',-0.3:0.3:1.2)
formatFigs

subplot(2,2,3);
hold on;
plot((1:size(novReg,2))*.005-.3,smoothdata(mean(novReg/.005,'omitnan'),'gaussian',5),'Color',[4 178 178]/255)
plot((1:size(novRnd,2))*.005-.3,smoothdata(mean(novRnd/.005,'omitnan'),'gaussian',5),'Color',[164 83 160]/255)
plot((1:size(tuneResp,2))*.005-.3,smoothdata(mean(tuneResp/.005),'gaussian',5),'k','Color',[140 140 140]/255)

%
xline([0 .3 .6 .9],'--')
xline(1.2)
xlim([0 320*.005]-0.3)

xlabel('Time (s)')
ylabel('Firing Rate (Hz)')
set(gca,'XTick',-0.3:0.3:1.2)
formatFigs

end

