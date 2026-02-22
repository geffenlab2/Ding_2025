

datadir = 'Data';
filedir = fullfile(datadir,'LMEData');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

%%

% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF

load(fullfile(filedir,filenames{3}))
x = 9:17;

% Load REG data
Session = (sessionIdx);
NeuronID = (1:length(sessionIdx))';
REG = repmat({'REG'},size(sessionIdx));
RND = repmat({'RND'},size(sessionIdx));
REGRND = REG; % 0=REG, 1=RND
Laser = (zeros(size(sessionIdx)));
ResponseREG = mean(respReg(:,x),2);
ResponseREGLaser = mean(respRegLaser(:,x),2);

% Concat RND data
Session = [Session; Session];
NeuronID = [NeuronID; NeuronID];
REGRND = [REGRND; RND];
Laser = [Laser; Laser];
ResponseRND = mean(respRnd(:,x),2);
ResponseRNDLaser = mean(respRndLaser(:,x),2);

% % Concat laser data
% LaserResp = [mean(respRegLaser(:,x),2);mean(respRndLaser(:,x),2)];
% Session = [Session;Session];
% REGRND = [REGRND; REGRND];
% Laser = [Laser; Laser+1];
% Response = [Response; LaserResp];
% NeuronID = [NeuronID;NeuronID];

%% Run Test

Response = [ResponseRNDLaser; ResponseREGLaser];
n = 1000;
nREG = length(ResponseREG);

effect = mean(ResponseREG) - mean(ResponseRND);
permHist = zeros(n,1);
for ii = 1:n
    idx = randperm(length(Response));
    shuffledResp = Response(idx);

    shuffledREG = shuffledResp(1:nREG);
    shuffledRND = shuffledResp((nREG+1):end);
    
    permHist(ii) = mean(shuffledREG) - mean(shuffledRND);
end

fivePercent = prctile(permHist,2.5);
ninetyfivePercent = prctile(permHist,97.5);
meanPercent = mean(permHist);
p = (sum(permHist >= effect)+1) / (n+1);
%%
fprintf("VIP\n")
fprintf("Results: [%02f %02f], m=%02f, o=%02f, p=%03g\n",fivePercent,ninetyfivePercent,meanPercent,effect,p);

