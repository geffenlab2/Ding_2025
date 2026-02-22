

datadir = 'Data';
filedir = fullfile(datadir,'LMEData');
filenames = dir(filedir);
filenames(1:2) = [];
filenames = {filenames.name}';

%%

% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF
strain = zeros(3,1);
AllRespREG = [];
AllRespREGLaser = [];
AllRespRND = [];
AllRespRNDLaser = [];

for ii = 1:3
load(fullfile(filedir,filenames{ii}))
x = 9:17;

strain(ii) = size(respReg,1);

% Load REG data

ResponseREG = mean(respReg(:,x),2);
ResponseREGLaser = mean(respRegLaser(:,x),2);

AllRespREG = [AllRespREG;ResponseREG];
AllRespREGLaser = [AllRespREGLaser;ResponseREGLaser];
% Concat RND data

ResponseRND = mean(respRnd(:,x),2);
ResponseRNDLaser = mean(respRndLaser(:,x),2);
AllRespRND = [AllRespRND;ResponseRND];
AllRespRNDLaser = [AllRespRNDLaser;ResponseRNDLaser];
end
% % Concat laser data
% LaserResp = [mean(respRegLaser(:,x),2);mean(respRndLaser(:,x),2)];
% Session = [Session;Session];
% REGRND = [REGRND; REGRND];
% Laser = [Laser; Laser+1];
% Response = [Response; LaserResp];
% NeuronID = [NeuronID;NeuronID];

%% Run Test
n = 1000;

PV = 1:strain(1);
SST =(1:strain(2)) + strain(1);
VIP =(1:strain(3)) + strain(1) + strain(2);

dV = (AllRespREGLaser(VIP) - AllRespREG(VIP)) - (AllRespRNDLaser(VIP) - AllRespRND(VIP));
dS = (AllRespREGLaser(SST) - AllRespREG(SST)) - (AllRespRNDLaser(SST) - AllRespRND(SST));
dP = (AllRespREGLaser(PV) - AllRespREG(PV)) - (AllRespRNDLaser(PV) - AllRespRND(PV));
effect = mean(dV) - ((mean(dS)+mean(dP))/2);
permHist = zeros(n,1);
for ii = 1:n
    idx = randperm(length(AllRespREG));
    Vidx = idx(VIP);
    Sidx = idx(SST);
    Pidx = idx(PV);

    dV = (AllRespREGLaser(Vidx) - AllRespREG(Vidx)) - (AllRespRNDLaser(Vidx) - AllRespRND(Vidx));
    dS = (AllRespREGLaser(Sidx) - AllRespREG(Sidx)) - (AllRespRNDLaser(Sidx) - AllRespRND(Sidx));
    dP = (AllRespREGLaser(Pidx) - AllRespREG(Pidx)) - (AllRespRNDLaser(Pidx) - AllRespRND(Pidx));
    
    permHist(ii) = mean(dV) - ((mean(dS)+mean(dP))/2);
end

fivePercent = prctile(permHist,2.5);
ninetyfivePercent = prctile(permHist,97.5);
meanPercent = mean(permHist);
p = (sum(permHist <= effect)+1) / (n+1);

fprintf("VIP vs PV/SST\n")
fprintf("Results: [%02f %02f], m=%02f, o=%02f, p=%0.3g\n",fivePercent,ninetyfivePercent,meanPercent,effect,p);

