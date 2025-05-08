function params = setFigParams(type)
% setFigParams
%  
% Share figure settings to make everything look uniform

if nargin < 1
    type = 0;
end

%% General params
params.axisLineWidth = 1;
params.lineWidth = 1;

%% Figure type specific params
switch type
    case 0
    case 1
end



end

