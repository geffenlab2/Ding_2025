function printANOVAoutput(aov)
% printANOVAoutput(aov)
% 

fprintf("p-value (popsize): %0.3g\n",aov.stats.pValue(1));
fprintf("F-stat (popsize): (%d), %.2f\n",aov.stats.DF(1),aov.stats.F(1));
fprintf("Effect Size (popsize): %0.4g\n",  aov.stats.SumOfSquares(1)/sum(aov.stats.SumOfSquares(1:end-1)));

fprintf('\n')
fprintf("p-value (context): %0.3g\n",aov.stats.pValue(2));
fprintf("F-stat (context): (%d), %.2f\n",aov.stats.DF(2),aov.stats.F(2));
fprintf("Effect Size (context): %0.4g\n",  aov.stats.SumOfSquares(2)/sum(aov.stats.SumOfSquares(1:end-1)));

end

