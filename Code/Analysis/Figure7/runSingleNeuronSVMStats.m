function runSingleNeuronSVMStats(filename)
%RUNSINGLENEURONSVMSTATS Summary of this function goes here
%   Detailed explanation goes here

load(filename)

%% 5 ijk laser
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

%% Get multiple comparison tables
pv_mc = pv_aov.multcompare(["popsize" "classtype"]);
sst_mc = som_aov.multcompare(["popsize" "classtype"]);
vip_mc = vip_aov.multcompare(["popsize" "classtype"]);

fprintf("pv_laser: %0.4g, p = %0.3g\n",pv_mc.MeanDifference(6),pv_mc.pValue(6))
fprintf("sst_laser: %0.4g, p = %0.3g\n",sst_mc.MeanDifference(6),sst_mc.pValue(6))
fprintf("vip_laser: %0.4g, p = %0.3g\n",vip_mc.MeanDifference(6),vip_mc.pValue(6))

end

