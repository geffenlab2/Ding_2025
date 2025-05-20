
datadir = getpref('Ding2025','Data');
filedir = fullfile(datadir,'Figure6');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

for ii = 1:length(filenames)
%%
load(filenames{ii})
fprintf(filenames{ii})
fprintf('\n');

x = 9:17;
meanData = [mean(resp(:,x),2) mean(respReg(:,x),2) mean(respRnd(:,x),2) mean(respRegLaser(:,x),2) mean(respRndLaser(:,x),2)];
meanTable = table(meanData(:,2),meanData(:,3),meanData(:,4),meanData(:,5),'VariableNames',{'resp1','resp2','resp3','resp4'});
within = table([1 0 1 0]',[0 0 1 1]','VariableNames',{'REGRND' 'LIGHT'});
within.REGRND = categorical(within.REGRND);
within.LIGHT  = categorical(within.LIGHT);

rmModel = fitrm(meanTable, 'resp1-resp4~1', 'WithinDesign', within, 'WithinModel','REGRND+LIGHT');
rmANOVA = ranova(rmModel, 'WithinModel','REGRND*LIGHT');
mcREGRND = multcompare(rmModel,'REGRND','by','LIGHT');
mcLIGHT = multcompare(rmModel,'LIGHT','by','REGRND');

%% Display stats
fprintf("\nLight Effect:\n")
fprintf("p-value: %0.3g\n",rmANOVA.pValue(5));
fprintf("F-stat: (%d), %.2f\n",rmANOVA.DF(5),rmANOVA.F(5));
fprintf("Effect Size: %0.4g\n", rmANOVA.SumSq(5)/sum(rmANOVA.SumSq));

fprintf("\nREGRND Effect:\n")
fprintf("p-value: %0.3g\n",rmANOVA.pValue(3));
fprintf("F-stat: (%d), %.2f\n",rmANOVA.DF(3),rmANOVA.F(3));
fprintf("Effect Size: %0.4g\n",  rmANOVA.SumSq(3)/sum(rmANOVA.SumSq));

fprintf("\nInteraction Effect:\n")
fprintf("p-value: %0.3g\n",rmANOVA.pValue(7));
fprintf("F-stat: (%d), %.2f\n",rmANOVA.DF(7),rmANOVA.F(7));
fprintf("Effect Size: %0.4g\n",  rmANOVA.SumSq(7)/sum(rmANOVA.SumSq));

fprintf("\n");
fprintf("MC_LIGHTNOLIGHT_RND: %0.3g, p = %0.3g\n",mcLIGHT.Difference(1),mcLIGHT.pValue(1))
fprintf("MC_LIGHTNOLIGHT_REG: %0.3g, p = %0.3g\n",mcLIGHT.Difference(3),mcLIGHT.pValue(3))
fprintf("MC_REGRND_LIGHT: %0.3g, p = %0.3g\n",mcREGRND.Difference(3),mcREGRND.pValue(3))
fprintf("MC_REGRND_NOLIGHT: %0.3g, p = %0.3g\n",mcREGRND.Difference(1),mcREGRND.pValue(1))

%% Sound response
[~,p1] = ttest(mean(resp(:,x),2));
[~,p2] = ttest(mean(respLaser(:,x),2));
[~,p3] = ttest(mean(resp(:,x),2),mean(respLaser(:,x),2));

fprintf("\nSR\n")
fprintf("NOLIGHT: %0.3g, p = %0.3g\n", mean(mean(resp(:,x),2)),p1);
fprintf("LIGHT: %0.3g, p = %0.3g\n", mean(mean(respLaser(:,x),2)),p2);
fprintf("DIFF: %0.3g, p = %0.3g\n", mean(mean(resp(:,x)-respLaser(:,x),2)),p3);

end