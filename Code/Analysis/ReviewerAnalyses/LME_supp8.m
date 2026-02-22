

% datadir = getpref('Ding2025','Data');
filedir = fullfile('Ding_2025','Data','SupplementalFigure8');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

%%

% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF

load(filenames{3})
sessionIdx = sessionIdx(:);
meanResps = meanResps(:);
meanRespsLaser = meanRespsLaser(:);
x = 9:17;
%%
% Load no light data
Session = (sessionIdx);
LASER = (zeros(size(sessionIdx))); % 0=NO, 1=YES
Response = meanResps;

% Concat light data
Session = [Session; Session];
LASER = [LASER; LASER+1];
Response = [Response; meanRespsLaser];

% Format typing
Session = categorical(Session);
LASER = categorical(LASER);
Response = double(Response);

% Put into table
z = table(Session, LASER, Response);

%% Fit model

lme = fitlme(z, 'Response ~ LASER + (1|Session)');
disp(lme)

% %% Pairwise post-hoc tests
% p = zeros(1,4);
% Hmat = [0 0 1 0;   % REG On vs Off
%         0 0 1 1;   % RND On vs Off
%         0 1 0 0;   % RND vs REG (Off)
%         0 1 0 1];  % RND vs REG (On)
% 
% for i = 1:4
%     p(i) = coefTest(lme,Hmat(i,:));
% end
% p_bonf = min(p * numel(p), 1)

return
%% Normality tests
kstest(mean(respReg(:,x),2))
kstest(mean(respRegLaser(:,x),2))
kstest(mean(respRnd(:,x),2))
kstest(mean(respRndLaser(:,x),2))


