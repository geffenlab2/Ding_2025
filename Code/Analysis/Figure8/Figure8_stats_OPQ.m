
%% 
datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure7','Figure7_svm_avx_rnd.mat');
RND = load(filename);

datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure7','Figure7_svm_avx_reg.mat');
REG = load(filename);

%% 5 ijk laser
PV = 1:4;
SOM = 5:8;
VIP = 9:20;

for ii = 1:20
    reg_mean_corr_sr(ii,:) = mean(REG.svm_perf{ii,4}.test_corr*100);
    reg_mean_corr_rr(ii,:) = mean(REG.svm_perf{ii,5}.test_corr*100);
    rnd_mean_corr_sr(ii,:) = mean(RND.svm_perf{ii,4}.test_corr*100);
    rnd_mean_corr_rr(ii,:) = mean(RND.svm_perf{ii,5}.test_corr*100);
end

PV_y = [reg_mean_corr_sr(PV,1:6)-reg_mean_corr_rr(PV,1:6);rnd_mean_corr_sr(PV,1:6)-rnd_mean_corr_rr(PV,1:6)];
SOM_y = [reg_mean_corr_sr(SOM,1:6)-reg_mean_corr_rr(SOM,1:6);rnd_mean_corr_sr(SOM,1:6)-rnd_mean_corr_rr(SOM,1:6)];
VIP_y = [reg_mean_corr_sr(VIP,1:6)-reg_mean_corr_rr(VIP,1:6);rnd_mean_corr_sr(VIP,1:6)-rnd_mean_corr_rr(VIP,1:6)];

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
fprintf('\nPanel 8o\n')
printANOVAoutput(vip_aov);

fprintf('\nPanel 8p\n')
printANOVAoutput(pv_aov);

fprintf('\nPanel 8q\n')
printANOVAoutput(som_aov);