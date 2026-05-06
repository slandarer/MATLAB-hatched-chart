clc; clear; close all

%% Change face color for hatched bar chart
figure(1)
y = [2 2 3 2 5; 2 5 6 2 5; 9 8 9 2 5];

HB1 = hatchedBar(y, 'HatchType',{'/','\','.','x','-'});
HB1 = HB1.draw();
HB1 = HB1.legend({'AAAAAAA','BBBBBBB','CCCCCCC','DDDDDDD','EEEEEEE'}, 'FontName','Cambria', 'FontSize',11);


% Change face color
% Palette: user-defined nx3 matrix (values in [0,1])
colorList = [ 52   101   117
             121   172   189
             155   177   187
             236   189   149
             228   222   206]./255;

barHdl = findobj(gca, 'Type','Bar', 'Tag','barBox');
lgdHdl = findobj(gca, 'Type','Patch', 'Tag','barBox');
for i = 1:length(barHdl)
    set(barHdl(length(barHdl) + 1 - i), 'FaceColor',colorList(i,:))
    set(lgdHdl(length(barHdl) + 1 - i), 'FaceColor',colorList(i,:))
end

%% Change face color for stacked horizontal hatched bar chart
figure(2)
y = [2 2 -3 -2 5; -2 -5 6 5 3; 9 8 9 2 1; -3 -5 6 2 2];

HB2 = shadowHist(y, 'ShadowType',{'/','\','.','x','|'}, 'stacked', 'Horizontal','on');
HB2 = HB2.draw();
HB2 = HB2.legend({'AAAAAAA','BBBBBBB','CCCCCCC','DDDDDDD','EEEEEEE'}, 'FontName','Cambria', 'FontSize',11);

% Change face color
% Palette: user-defined nx3 matrix (values in [0,1])
colorList = [ 52   101   117
             121   172   189
             155   177   187
             236   189   149
             228   222   206]./255;

barHdl = findobj(gca, 'Type','Bar', 'Tag','barBox');
lgdHdl = findobj(gca, 'Type','Patch', 'Tag','barBox');
for i = 1:length(barHdl)
    set(barHdl(length(barHdl) + 1 - i), 'FaceColor',colorList(i,:))
    set(lgdHdl(length(barHdl) + 1 - i), 'FaceColor',colorList(i,:))
end