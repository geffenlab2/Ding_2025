

datadir = getpref('Ding2025','Data');
filedir = fullfile('Ding_2025','Data','LMEData');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

%%

strains = {'PV','SST','VIP'};
t = [];
% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF, strain

for ii = 1:3
load(fullfile(filedir,filenames{ii}))
x = 9:17;

% Load REG data
Session = (sessionIdx);
NeuronID = (1:length(sessionIdx))';
Response = (mean(respReg(:,x),2)- mean(respRnd(:,x),2)) - (mean(respRegLaser(:,x),2)-mean(respRndLaser(:,x),2));
Strain = repmat({strains{ii}},size(NeuronID));

% Format typing
Session = categorical(Session);
NeuronID = categorical(NeuronID);
Response = double(Response);
Strain = categorical(Strain);

% Put into table
z = table(Session, NeuronID, Response, Strain);
t = [t;z];
end
%% Fit model

lme = fitlme(t, 'Response ~ Strain + (1|Session)');
disp(lme)

%
Hmat = [1 0 -1;   % PV vs VIP
        0 1 -1;   % SST vs VIP
        1 -1 0];   % PV vs SST
S_cat = unique(t.Strain);
efsize = zeros(3,1);
ef = meanEffectSize(t.Response(t.Strain==S_cat(1)),t.Response(t.Strain==S_cat(3)));
efsize(1) = ef.Effect;
ef = meanEffectSize(t.Response(t.Strain==S_cat(2)),t.Response(t.Strain==S_cat(3)));
efsize(2) = ef.Effect;
ef = meanEffectSize(t.Response(t.Strain==S_cat(1)),t.Response(t.Strain==S_cat(2)));
efsize(3) = ef.Effect;

for i = 1:3
    [p,F,df1,df2] = coefTest(lme,Hmat(i,:));
    fprintf('Test %d, p=%0.3g,F=%0.3f,df1=%d,df2=%d\n',i,p,F,df1,df2);
end

%%
Hmat = [1 0 0;   % VIP
        0 1 0;   % PV
        0 0 1];   % SST

for i = 1:3
    [p,F,df1,df2] = coefTest(lme,Hmat(i,:));
    fprintf('Test %d, p=%0.3g,F=%0.3f,df1=%d,df2=%d\n',i,p,F,df1,df2);
end
