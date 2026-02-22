

% datadir = getpref('Ding2025','Data');
filedir = fullfile('Ding_2025','Data','LMEData','vgat');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

%%

% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF

load(filenames{4})
x = 9:17;

% Load REG data
Session = (sessionIdx);
NeuronID = (1:length(sessionIdx))';
REGRND = (zeros(size(sessionIdx))); % 0=REG, 1=RND
Response = mean(respReg(:,x),2);

% Concat RND data
Session = [Session; Session];
NeuronID = [NeuronID; NeuronID];
REGRND = [REGRND; REGRND+1];
Response = [Response; mean(respRnd(:,x),2)];

% Concat Tune data
Session = [Session; sessionIdx];
NeuronID = [NeuronID; (1:length(sessionIdx))'];
REGRND = [REGRND; zeros(size(sessionIdx))+2];
Response = [Response; mean(resp(:,x),2)];

% Format typing
Session = categorical(Session);
NeuronID = categorical(NeuronID);
REGRND = categorical(REGRND);
Response = double(Response);

% Put into table
z = table(Session, NeuronID, REGRND, Response);

%% Fit model

lme = fitlme(z, 'Response ~ REGRND + (1|Session)');
disp(lme)

%%
% [1 0 0] =REG, [[1 1 0] = RND [1  1 1] = Tine
% [0 -1 0] = reg rnd, [0 -1 -1] = regtune, [0 0 -1] = rnd tune

Hmat = [1 0 0;   % REG
        -1 1 0;  % RND
        -1 0 1;% Tune
        0 1 0; % REGRND
        0 0 1; %REGtune
        0 1 -1;]; %RNDTune 

ef = meanEffectSize(z.Response(double(z.REGRND)==1),z.Response(double(z.REGRND)==2));
effs(4) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.REGRND)==1),z.Response(double(z.REGRND)==3));
effs(5) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.REGRND)==2),z.Response(double(z.REGRND)==3));
effs(6) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.REGRND)==1));
effs(1) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.REGRND)==2));
effs(2) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.REGRND)==3));
effs(3) = ef.Effect;
testtype = { 'REG' 'RND' 'Tune' 'REGRND' 'REGTune' 'RNDTune'};

for i = 1:6
    [p,F,df1,df2] = coefTest(lme,Hmat(i,:));
    fprintf('Test %s, p=%0.3g,F=%0.3f,df1=%d,df2=%d,effect=%0.3f\n',testtype{i},p,F,df1,df2,effs(i));
end

return
%% Normality tests
kstest(mean(respReg(:,x),2))
kstest(mean(respRegLaser(:,x),2))
kstest(mean(respRnd(:,x),2))
kstest(mean(respRndLaser(:,x),2))


