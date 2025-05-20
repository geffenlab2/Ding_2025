

datadir = getpref('Ding2025','Data');
filedir = fullfile(datadir,'Figure4/');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';
load(filenames{2});


%%
respWin = (1:20) + 60;
respTable = table(mean(reg_pos_resp(:,respWin),2),mean(rnd_pos_resp(:,respWin),2),mean(tune_pos_resp(:,respWin),2),...
    'VariableNames',{'context1' 'context2' 'context3'});
withinDesign = table([1 2 3]','VariableNames',{'context'});

rmModel = fitrm(respTable, 'context1-context3~1', 'WithinDesign', withinDesign);
rmANOVA = ranova(rmModel);
mcTable = multcompare(rmModel,'context');

fprintf('Repeated-measures Anova\n')
fprintf("p-value: %0.3g\n",rmANOVA.pValue(1));
fprintf("F-stat: (%d), %.2f\n",rmANOVA.DF(1),rmANOVA.F(1));
fprintf("Effect Size: %0.4g\n",  rmANOVA.SumSq(1)/sum(rmANOVA.SumSq));
fprintf('\n')

fprintf("MC_REGRND: %0.3g, p = %0.3g\n",mcTable(1,3).Difference,mcTable(1,5).pValue)
fprintf("MC_BASEREG: %0.3g, p = %0.3g\n",mcTable(2,3).Difference,mcTable(2,5).pValue)
fprintf("MC_BASERND: %0.3g, p = %0.3g\n",mcTable(4,3).Difference,mcTable(4,5).pValue)
fprintf('\n')

%%
for ii = 1:3

respWin = (1:20) + 60 + ii*60;
[~,p] = ttest(mean(reg_pos_resp(:,respWin),2),mean(rnd_pos_resp(:,respWin),2));
m = mean(mean(reg_pos_resp(:,respWin),2)-mean(rnd_pos_resp(:,respWin),2))/.005;

fprintf('Paired t-test for ripple %d\n',ii+1);
fprintf("p-value: %0.2g\n",p);
fprintf("Effect Size: %0.4g\n",m);
fprintf("\n");

end