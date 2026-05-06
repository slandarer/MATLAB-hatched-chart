clc; clear; close all


%% Display bar labels
figure(1)
y = [2 2 3 2 5 4 2 2 2 1;2 2 3 2 5 4 2 4 3 6];

HB1 = hatchedBar(y, 'HatchType',{'/','\','x','.','_','|','+','w','k','gray'});
HB1 = HB1.draw();

barHdl = findobj(gca, 'Tag','barBox', 'Type','Bar');
for i=1:length(barHdl)
    xtips = barHdl(i).XEndPoints;
    ytips = barHdl(i).YEndPoints;
    labels = string(barHdl(i).YData);
    text(xtips, ytips, labels, 'HorizontalAlignment','center',...
        'VerticalAlignment','bottom', 'FontName','Times New Roman')
end


%% Display bar labels for horizontal bar chart
figure(2)
y = [2 2 3 2 5 4 2 2 2 1;2 2 3 2 5 4 2 4 3 6];

HB2 = hatchedBar(y, 'HatchType',{'/','\','x','.','_','|','+','w','k','gray'}, 'Horizontal','on');
HB2 = HB2.draw();

barHdl = findobj(gca, 'Tag','barBox', 'Type','Bar');
for i = 1:length(barHdl)
    xtips = barHdl(i).XEndPoints;
    ytips = barHdl(i).YEndPoints;
    labels = " " + string(barHdl(i).YData);
    text(ytips, xtips, labels, 'HorizontalAlignment','left',...
        'VerticalAlignment','middle', 'FontName','Times New Roman')
end


%% Display bar labels for stacked bar chart
figure(3)
y = [2 3 -3 2 5 -4 2 2 2 6;-2 2 3 2 -5 -4 2 4 3 2];

HB3 = shadowHist(y, 'HatchType',{'/','\','x','.','_','|','+','w','k','g'}, 'stacked');
HB3 = HB3.draw();

barHdl = findobj(gca, 'Tag','barBox', 'Type','Bar');
for i = 1:length(barHdl)
    xtips = barHdl(i).XEndPoints;
    ytips = barHdl(i).YEndPoints;
    labels = string(barHdl(i).YData);
    text(xtips + .5, ytips, labels, 'HorizontalAlignment','center',...
        'VerticalAlignment','bottom', 'FontName','Times New Roman')
end


%% Display bar labels for stacked horizontal bar chart
figure(4)
y = [2 2 -3 -2 -5; -2 -5 6 2 5; 9 8 9 2 5; -3 -5 6 2 5; 4 8 5 2 5];

% Create stacked horizontal hatched bar chart object
HB4 = hatchedBar(y, 'HatchType',{'/','\','.','x','|'}, 'stacked', 'Horizontal','on');
HB4 = HB4.draw();

barHdl = findobj(gca, 'Tag','barBox', 'Type','Bar');
for i = 1:length(barHdl)
    xtips = barHdl(i).XEndPoints;
    ytips = barHdl(i).YEndPoints;
    labels = string(barHdl(i).YData);
    text(ytips, xtips + .42, labels, 'HorizontalAlignment','center',...
        'VerticalAlignment','baseline', 'FontName','Times New Roman')
end
