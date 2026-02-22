

% datadir = getpref('Ding2025','Data');
filename = fullfile('Ding_2025','Data','SupplementalFigure3','FigureCtrl_NovelRipple_tuning.mat');


%%

% Make a table with the following columns:
% Response (dF/F), session id, cell id, opto ON/OFF

load(filename)
x = 9:17;
meanCtrl(:,1) = mean(novelRipple_ctrl_noLaser(:,x),2,'omitnan');
meanCtrl(:,2) = mean(novelRipple_ctrl_Laser(:,x),2,'omitnan');
meanAll(:,1) = mean(novelRipple_allmice_noLaser(:,x),2,'omitnan');
meanAll(:,2) = mean(novelRipple_allmice_Laser(:,x),2,'omitnan');

%%
% Concat normal data
Ctrl = zeros(length(meanAll),1);
LASER = (zeros(size(Ctrl))); % 0=NO, 1=YES
Response = meanAll(:,1);

% Concat normal data laser
Ctrl = [Ctrl; Ctrl];
LASER = [LASER; LASER+1]; % 0=NO, 1=YES
Response = [Response; meanAll(:,2)];

% Concat control data
Ctrl = [Ctrl; ones(length(meanCtrl),1)];
LASER = [LASER; zeros(length(meanCtrl),1)];
Response = [Response; meanCtrl(:,1)];

% Concat control data laser
Ctrl = [Ctrl; ones(length(meanCtrl),1)];
LASER = [LASER; ones(length(meanCtrl),1)];
Response = [Response; meanCtrl(:,2)];

% Format typing
Ctrl = categorical(Ctrl);
LASER = categorical(LASER);
Response = double(Response);

% Put into table
z = table(Ctrl, LASER, Response);

%% Fit model

lme = fitlme(z, 'Response ~ LASER*Ctrl + 1');
disp(lme)


%%

Hmat = [0 0 -1 0;   % all On vs Off
        0 0 -1 -1;
         0 0 0 -1;];   % ctrl On vs Off

ef = meanEffectSize(z.Response(double(z.LASER)==1&double(z.Ctrl)==1),z.Response(double(z.LASER)==2&double(z.Ctrl)==1));
effs(1) = ef.Effect;
ef = meanEffectSize(z.Response(double(z.LASER)==1&double(z.Ctrl)==2),z.Response(double(z.LASER)==2&double(z.Ctrl)==2));
effs(2) = ef.Effect;

for i = 1:2
    [p,F,df1,df2] = coefTest(lme,Hmat(i,:));
    fprintf('Test %d, p=%0.3g,F=%0.3f,df1=%d,df2=%d,effect=%0.3f\n',i,p,F,df1,df2,effs(i));
end
[p,F,df1,df2] = coefTest(lme,Hmat(3,:));
    fprintf('Test %d, p=%0.3g,F=%0.3f,df1=%d,df2=%d,effect=%0.3f\n',i,p,F,df1,df2,0);
% [1 0 0 0] all no LIGHT
% [1 0 1 0] all LIGHT
% [1 1 0 0] ctrl no LIGHT
% [1 1 1 1] ctrl LIGHT




return
%% Normality tests
kstest(mean(respReg(:,x),2))
kstest(mean(respRegLaser(:,x),2))
kstest(mean(respRnd(:,x),2))
kstest(mean(respRndLaser(:,x),2))


