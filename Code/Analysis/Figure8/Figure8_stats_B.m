

datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure7','Figure7_svm_avx_rnd.mat');
rnd = load(filename);

datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure7','Figure7_svm_avx_reg.mat');
reg = load(filename);

%% 5b


for ii = 1:20
    mean_corr_sr(ii,:) = mean(reg.svm_perf{ii,4}.test_corr*100);
    mean_corr_rr(ii,:) = mean(rnd.svm_perf{ii,4}.test_corr*100);
end

y = [mean_corr_sr;mean_corr_rr];
y = y(:,1:6);
popsize = [repmat("1",40,1); repmat("12",40,1); repmat("25",40,1); repmat("50",40,1); repmat("100",40,1); repmat("200",40,1);];
classtype = [repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1);...
    repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1);repmat("SR",20,1); repmat("RR",20,1)];

factors = {popsize,classtype};

aov = anova(factors,y(:),FactorNames=["popsize" "classtype"]);

fprintf('REG vs RND, 8b\n')
printANOVAoutput(aov);