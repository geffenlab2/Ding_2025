

datadir = getpref('Ding2025','Data');
filedir = fullfile(datadir,'Figure5');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

panelNames = {'Panel C2F', 'Panel G2H', 'Panel K2N', 'Panel O2R'};
n = length(filenames);
for ii = 1:n

    load(fullfile(filedir,filenames{ii}))

    x = 9:17;
    
    respM = mean(resp(:,x),2);
    respRegM = mean(respReg(:,x),2);
    respRndM = mean(respRnd(:,x),2);
    


    respTable = table(respM,respRegM,respRndM,...
    'VariableNames',{'context1' 'context2' 'context3'});
    withinDesign = table([1 2 3]','VariableNames',{'context'});

    rmModel = fitrm(respTable, 'context1-context3~1', 'WithinDesign', withinDesign);
    rmANOVA = ranova(rmModel);
    mcTable = multcompare(rmModel,'context');
    
    fprintf('Stats for %s\n',panelNames{ii});

    fprintf("p-value: %0.3g\n",rmANOVA.pValue(1));
    fprintf("F-stat: (%d), %.2f\n",rmANOVA.DF(1),rmANOVA.F(1));
    fprintf("Effect Size: %0.4g\n",  rmANOVA.SumSq(1)/sum(rmANOVA.SumSq));
    
    fprintf("\n");

    fprintf("MC_BASEREG: %0.3g, p = %0.3g\n",mcTable(1,3).Difference,mcTable(1,5).pValue)
    fprintf("MC_BASERND: %0.3g, p = %0.3g\n",mcTable(2,3).Difference,mcTable(2,5).pValue)
    fprintf("MC_REGRND: %0.3g, p = %0.3g\n",mcTable(4,3).Difference,mcTable(4,5).pValue)

    [~,p] = ttest(regrndIdxAll(contextPref==1));
    fprintf("REGRNDIdx: (%d), %0.3g, p = %0.3g\n",sum(contextPref==1),mean(regrndIdxAll(contextPref==1)),p);

    prefPerc = [sum(contextPref==1) sum(contextPref==2) sum(contextPref==3)]/length(contextPref);
    fprintf("ContextPref: %0.3f, %0.3f, %0.3f\n",prefPerc);
    fprintf("\n");
end

%%

