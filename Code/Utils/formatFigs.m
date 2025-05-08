function formatFigs(type)
% formatFigs(type)
% 
%

if nargin < 1
    type = '';
end

%% Shared formatting
set(gca,'TickDir','out')
set(gca,'Box','off')
set(gca,'FontSize',16)
set(gca,'FontName','Arial')
set(gca,'LineWidth',1)

ax = gca;
ax.Title.FontWeight = 'normal';

%%
switch type
    case '5B'
        ylim([40 100])

    case '5D'
        ylim([35 75])
    case '1A'
    case '4'
        set(gca,'FontSize',12)
    otherwise
end

%% Colors
% REG = [4 178 178]
% RND = [164 83 160]
% Tune = [140 140 140]

end

