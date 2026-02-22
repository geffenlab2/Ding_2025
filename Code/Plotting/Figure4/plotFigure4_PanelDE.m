function plotFigure4_PanelDE
% plotFigure4_PanelDE
% 

load('Figure4REV_NewNateAverages','barVals','barStd','reg_pos_resp','rnd_pos_resp','tune_pos_resp');
%%
subplot(2,2,2);
hold on;

shadedErrorBar(((1:size(reg_pos_resp,2))-60)/200,reg_pos_resp/.005,...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[4 178 178]/255});
shadedErrorBar(((1:size(rnd_pos_resp,2))-60)/200,rnd_pos_resp/.005,...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[164 83 160]/255});
shadedErrorBar(((1:size(tune_pos_resp,2))-60)/200,tune_pos_resp/.005,...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[140 140 140]/255});

plot(([1 25])/200,[0.12,0.12],'r')
xline([0 300 600 900]/5/200,'--')
xline(1200/5/200)
xlim([-.3 1.3])
set(gca,'XTick',-0.3:0.3:1.2)
xlabel('Time (s)')
ylabel('Firing Rate (Hz)')

legend({'REG' 'RND' 'Tune'},'location','nw')
formatFigs

%%

subplot(2,2,4);
set(gca,'XTick',1:3,'XTickLabel',{ 'TS' 'REG' 'RND'})
hold on;
bar(1,barVals(1)/.005,'FaceColor',[140 140 140]/255);
bar(2,barVals(2)/.005,'FaceColor',[4 178 178]/255);
bar(3,barVals(3)/.005,'FaceColor',[164 83 160]/255);
errorbar(1:3,barVals/.005,barStd/.005,'k.');

xlabel('Context')
ylabel('Firing Rate (Hz)')
formatFigs


end

