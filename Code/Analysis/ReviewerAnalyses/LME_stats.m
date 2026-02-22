

datadir = 'Data';
filedir = fullfile(datadir,'LMEData');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

%%

% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF

load(fullfile(filedir,filenames{2}))
x = 9:17;

% Load REG data
Session = (sessionIdx);
NeuronID = (1:length(sessionIdx))';
REG = repmat({'REG'},size(sessionIdx));
RND = repmat({'RND'},size(sessionIdx));
REGRND = REG; % 0=REG, 1=RND
Laser = (zeros(size(sessionIdx)));
Response = mean(respReg(:,x),2);

% Concat RND data
Session = [Session; Session];
NeuronID = [NeuronID; NeuronID];
REGRND = [REGRND; RND];
Laser = [Laser; Laser];
Response = [Response; mean(respRnd(:,x),2)];

% Concat laser data
LaserResp = [mean(respRegLaser(:,x),2);mean(respRndLaser(:,x),2)];
Session = [Session;Session];
REGRND = [REGRND; REGRND];
Laser = [Laser; Laser+1];
Response = [Response; LaserResp];
NeuronID = [NeuronID;NeuronID];

% Format typing
Session = categorical(Session);
NeuronID = categorical(NeuronID);
REGRND = categorical(REGRND);
Response = double(Response);

% Put into table
z = table(Session, NeuronID, REGRND, Laser, Response);

%% Fit model

lme = fitlme(z, 'Response ~ REGRND*Laser + (1|Session)');
disp(lme)

F = fitted(lme);
R = residuals(lme);

%% Pairwise post-hoc tests
p = zeros(1,4);
Hmat = [0 0 -1 0;   % REG On vs Off
        0 0 -1 -1;   % RND On vs Off
        0 -1 0 0;   % RND vs REG (Off)
        0 -1 0 -1];  % RND vs REG (On)

% [1 0 0 0] REG no LIGHT
% [1 0 1 0] REG LIGHT
% [1 1 0 0] RND no LIGHT
% [1 1 1 1] RND LIGHT
rr_cat = unique(z.REGRND);

ef = meanEffectSize(z.Response(double(z.Laser)==1&z.REGRND==rr_cat(1)),z.Response(double(z.Laser)==0&z.REGRND==rr_cat(1)));
effs(1) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.Laser)==1&z.REGRND==rr_cat(2)),z.Response(double(z.Laser)==0&z.REGRND==rr_cat(2)));
effs(2) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.Laser)==0&z.REGRND==rr_cat(1)),z.Response(double(z.Laser)==0&z.REGRND==rr_cat(2)));
effs(3) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.Laser)==1&z.REGRND==rr_cat(1)),z.Response(double(z.Laser)==1&z.REGRND==rr_cat(2)));
effs(4) = ef.Effect;
for i = 1:4
    [p,F,df1,df2] = coefTest(lme,Hmat(i,:));
    fprintf('Test %d, p=%0.3g,F=%0.3f,df1=%d,df2=%d,effect=%0.3f\n',i,p,F,df1,df2,effs(i));
end
% p_bonf = min(p * numel(p), 1)

% Light effect
Hvec = ([1 0 0 0] + [1 1 0 0]) - ([1 0 1 0]+[1 1 1 1]);
[p,F,df1,df2] = coefTest(lme,Hvec);
le = meanEffectSize(z.Response(double(z.Laser)==1),z.Response(double(z.Laser)==0));
fprintf('Light, p=%0.3g,F=%0.3f,df1=%d,df2=%d,effect=%0.3f\n',p,F,df1,df2,le.Effect);

% Context effect
Hvec = ([1 0 0 0] + [1 0 1 0]) - ([1 1 0 0]+[1 1 1 1]);
[p,F,df1,df2] = coefTest(lme,Hvec);
ce = meanEffectSize(z.Response(z.REGRND==rr_cat(1)),z.Response(z.REGRND==rr_cat(2)));
fprintf('Context, p=%0.3g,F=%0.3f,df1=%d,df2=%d,effect=%0.3f\n',p,F,df1,df2,ce.Effect);


% Interaction effect
Hvec = [0 0 0 1];
[p,F,df1,df2] = coefTest(lme,Hvec);
fprintf('Interaction, p=%0.3g,F=%0.3f,df1=%d,df2=%d\n',p,F,df1,df2);
return
%% Normality tests
kstest(mean(respReg(:,x),2))
kstest(mean(respRegLaser(:,x),2))
kstest(mean(respRnd(:,x),2))
kstest(mean(respRndLaser(:,x),2))


