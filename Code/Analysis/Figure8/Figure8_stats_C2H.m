
datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure8','Figure8_svm_avx.mat');
load(filename)

%% 8b

for ii = 1:20
    mean_corr_sr(ii,:) = mean(svm_perf{ii,2}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{ii,4}.test_corr*100);
end

y = [mean_corr_sr;mean_corr_rr];
y = y(:,1:6);
popsize = [repmat("1",40,1); repmat("12",40,1); repmat("25",40,1); repmat("50",40,1); repmat("100",40,1); repmat("200",40,1);];
classtype = [repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1);...
    repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1)];

factors = {popsize,classtype};

aov = anova(factors,y(:),FactorNames=["popsize" "classtype"]);

% display
fprintf('Stats for context vs sound response, 8b\n');
fprintf("p-value (popsize): %0.3g\n",aov.stats.pValue(1));
fprintf("F-stat (popsize): (%d), %.2f\n",aov.stats.DF(1),aov.stats.F(1));
fprintf("Effect Size (popsize): %0.4g\n",  aov.stats.SumOfSquares(1)/sum(aov.stats.SumOfSquares(1:end-1)));

fprintf('\n')
fprintf("p-value (context): %0.3g\n",aov.stats.pValue(2));
fprintf("F-stat (context): (%d), %.2f\n",aov.stats.DF(2),aov.stats.F(2));
fprintf("Effect Size (context): %0.4g\n",  aov.stats.SumOfSquares(2)/sum(aov.stats.SumOfSquares(1:end-1)));

%% 8c,d,e
PV = 1:4;
SOM = 5:8;
VIP = 9:20;

for ii = 1:20
    mean_corr_sr(ii,:) = mean(svm_perf{ii,2}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{ii,3}.test_corr*100);
end

PV_y = [mean_corr_sr(PV,1:6);mean_corr_rr(PV,1:6)];
SOM_y = [mean_corr_sr(SOM,1:6);mean_corr_rr(SOM,1:6)];
VIP_y = [mean_corr_sr(VIP,1:6);mean_corr_rr(VIP,1:6)];

n = size(PV_y,1);
popsize = [repmat("1",n,1); repmat("12",n,1); repmat("25",n,1); repmat("50",n,1); repmat("100",n,1); repmat("200",n,1);];
classtype = [repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);...
    repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1)];
factors = {popsize,classtype};
pv_aov = anova(factors,PV_y(:),FactorNames=["popsize" "classtype"]);


n = size(SOM_y,1);
popsize = [repmat("1",n,1); repmat("12",n,1); repmat("25",n,1); repmat("50",n,1); repmat("100",n,1); repmat("200",n,1);];
classtype = [repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);...
    repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1)];
factors = {popsize,classtype};
som_aov = anova(factors,SOM_y(:),FactorNames=["popsize" "classtype"]);

n = size(VIP_y,1);
popsize = [repmat("1",n,1); repmat("12",n,1); repmat("25",n,1); repmat("50",n,1); repmat("100",n,1); repmat("200",n,1);];
classtype = [repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);...
    repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1)];
factors = {popsize,classtype};
vip_aov = anova(factors,VIP_y(:),FactorNames=["popsize" "classtype"]);

% Display
fprintf('\nPanel 8c\n')
printANOVAoutput(vip_aov);

fprintf('\nPanel 8d\n')
printANOVAoutput(pv_aov);

fprintf('\nPanel 8e\n')
printANOVAoutput(som_aov);

%% 5c
PV = 1:4;
SOM = 5:8;
VIP = 9:20;

for ii = 1:20
    mean_corr_sr(ii,:) = mean(svm_perf{ii,4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(svm_perf{ii,5}.test_corr*100);
end

PV_y = [mean_corr_sr(PV,1:6);mean_corr_rr(PV,1:6)];
SOM_y = [mean_corr_sr(SOM,1:6);mean_corr_rr(SOM,1:6)];
VIP_y = [mean_corr_sr(VIP,1:6);mean_corr_rr(VIP,1:6)];

n = size(PV_y,1);
popsize = [repmat("1",n,1); repmat("12",n,1); repmat("25",n,1); repmat("50",n,1); repmat("100",n,1); repmat("200",n,1);];
classtype = [repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);...
    repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1)];
factors = {popsize,classtype};
pv_aov = anova(factors,PV_y(:),FactorNames=["popsize" "classtype"]);

n = size(SOM_y,1);
popsize = [repmat("1",n,1); repmat("12",n,1); repmat("25",n,1); repmat("50",n,1); repmat("100",n,1); repmat("200",n,1);];
classtype = [repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);...
    repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1)];
factors = {popsize,classtype};
som_aov = anova(factors,SOM_y(:),FactorNames=["popsize" "classtype"]);

n = size(VIP_y,1);
popsize = [repmat("1",n,1); repmat("12",n,1); repmat("25",n,1); repmat("50",n,1); repmat("100",n,1); repmat("200",n,1);];
classtype = [repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);...
    repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1);repmat("SR",n/2,1); repmat("RR",n/2,1)];
factors = {popsize,classtype};
vip_aov = anova(factors,VIP_y(:),FactorNames=["popsize" "classtype"]);

% Display
fprintf('\nPanel 8f\n')
printANOVAoutput(vip_aov);

fprintf('\nPanel 8g\n')
printANOVAoutput(pv_aov);

fprintf('\nPanel 8h\n')
printANOVAoutput(som_aov);
