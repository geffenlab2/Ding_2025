function plotFigure8_PanelC2Q
% plotFigure8_PanelC2Q
%   Detailed explanation goes here


figure('position',[165         106        1704         772]);

%% Plot tuning SVM
filename = 'Figure5_svm_avx.mat';
plotFigure8_PanelCDE(filename);

%% Plot context SVM
plotFigure8_LaserPanels(filename,[2 7 12]);

%% Plot REG SVM
filename = 'Figure5_svm_avx_reg.mat';
plotFigure8_LaserPanels(filename,[3 8 13]);

%% Plot RND SVM
filename = 'Figure5_svm_avx_rnd.mat';
plotFigure8_LaserPanels(filename,[4 9 14]);

%% Plot difference
plotFigure8_PanelOPQ

end

