
datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure7','Figure7_svm_avx_reg.mat');

fprintf('REG SVM \n')
runSingleNeuronSVMStats(filename);

datadir = getpref('Ding2025','Data');
filename = fullfile(datadir,'Figure7','Figure7_svm_avx_rnd.mat');

fprintf('\n')
fprintf('RND SVM \n')
runSingleNeuronSVMStats(filename);