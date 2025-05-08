function plotPanelsForOneGroup(filename,panels,dim,legendFlag,labelFlag)
% plotPanelsForOneGroup(filename,panels,dim,legendFlag)
% 
% Plots a column for figure3 based on the datafile specified.


load(filename)

%%
subplot(dim(1),dim(2),panels(1));
hold on;
x = ((-10:36)+1)/30;
xRange = 1:46;
shadedErrorBar(x(xRange),resp(:,xRange),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[140 140 140]/255});
shadedErrorBar(x(xRange),respReg(:,xRange),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color',[4 178 178]/255});
shadedErrorBar(x(xRange),respRnd(:,xRange),...
    {@(x)smoothdata(mean(x),'gaussian',5),@(x)std(x)/sqrt(size(x,1))},'lineprops',{'Color', [164 83 160]/255});


xline(0,'k-')
xline(0.3,'k-')

% Set y lim based on max and min values
ylim(getRange(resp(:,xRange),respRnd(:,xRange),respReg(:,xRange)));
xlim([-0.3 1.2])
if legendFlag
legend({'SR' 'REG' 'RND'},'location','se')
end
title(['n = ' num2str(size(resp,1))])
xlabel('Time (s)')
if labelFlag
ylabel('DeltaF/F')
end
formatFigs
% axis square
%%
subplot(dim(1),dim(2),panels(2));
hold on;
x = 9:17;
respM = mean(resp(:,x),2);
respRegM = mean(respReg(:,x),2);
respRndM = mean(respRnd(:,x),2);

m = mean([respM,respRegM,respRndM]);
s = std([respM,respRegM,respRndM])/sqrt(size(respM,1));
c = {[140 140 140]/255 [4 178 178]/255 [164 83 160]/255};
for ii = 1:3
bar(ii,m(ii),'FaceColor',c{ii});
errorbar(ii,m(ii),s(ii),'k.');
end

xlabel('Condition')
if labelFlag
ylabel('DeltaF/F')
end

% ylim([min(m) - 0.05 max(m) + 0.05]);
set(gca,'XTick',[1 2 3],'XTickLabel',{'SR' 'REG' 'RND'})
formatFigs
% axis square
%%
subplot(dim(1),dim(2),panels(3));
hold on;
scatter(respRndM,respRegM,'.')

xlim([-2 2])
ylim([-2 2])
refline(1,0)
xlabel('RND DeltaF/F')
if labelFlag
ylabel('REG DeltaF/F')
end
formatFigs
axis square

%% REGRND index plot

% Get index by preference
regrndIdx_noPref = regrndIdxAll(contextPref==1);
regrndIdx_regPref = regrndIdxAll(contextPref==2);
regrndIdx_rndPref = regrndIdxAll(contextPref==3);


subplot(dim(1),dim(2),panels(4));
hold on

if unique(contextPref) == 0
histogram(regrndIdxAll,-1:0.05:1)
xline(mean(regrndIdxAll),'k')
else
histogram(regrndIdx_noPref,-1:0.05:1)
histogram(regrndIdx_regPref,-1:0.05:1,'FaceColor',[4 178 178]/255)
histogram(regrndIdx_rndPref,-1:0.05:1,'FaceColor',[164 83 160]/255)

xline(mean(regrndIdx_noPref),'k')
xline(mean(regrndIdx_regPref),'k')
xline(mean(regrndIdx_rndPref),'k')
end



xlabel('REGRND index')
ylabel('n cells')
% legend({'Both' 'REG' 'RND'},'location','nw')

formatFigs
end

function yRange = getRange(resp,resprnd,respreg)

    x1 = smoothdata(mean(resp),'gaussian',5);
    x2 = smoothdata(mean(resprnd),'gaussian',5);
    x3 = smoothdata(mean(respreg),'gaussian',5);

    yAll = [x1,x2,x3];
    yRange(1) = min(yAll(:)) - 0.05;
    yRange(2) = max(yAll(:)) + 0.05;

end