% demo2

y = [2 2 -3 -2 -5; -2 -5 6 2 5; 9 8 9 2 5];

% Create horizontal hatched bar chart object
HB = hatchedBar(y,'HatchType',{'/','\','.','x','|'}, 'Horizontal','on');
HB = HB.draw();