


datadir = getpref('Ding2025','Data');
filedir = fullfile(datadir,'Figure3');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';
load(filenames{6});

%%
factors = [1*ones(length(regAdaptTau),1), 1*ones(length(regAdaptTau),1);...
           1*ones(length(rndAdaptTau),1), 2*ones(length(rndAdaptTau),1);...
           2*ones(length(regFacilTau),1), 1*ones(length(regFacilTau),1);...
           2*ones(length(rndFacilTau),1), 2*ones(length(rndFacilTau),1)];

y = [(regAdaptTau);(rndAdaptTau);(regFacilTau);(rndFacilTau)];

anova(factors,y,'FactorNames',{'AdaptVFacil','REGvRND'})