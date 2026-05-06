figure(1)
y = [2 2 3 2 5; 2 5 6 2 5; 9 8 9 2 5];

HB1 = hatchedBar(y, 'HatchType',{'/','\','.','_','+'}, 'Horizontal','on');
HB1 = HB1.draw();

% Create legend for hatched bar chart
HB1 = HB1.legend({'AAAAAAA','BBBBBBB','CCCCCCC','DDDDDDD','EEEEEEE'}, 'FontName','Arial', 'FontSize',11);




%%
figure(2)
y = [2 2 3 2 5 4 2 2 2 1;2 2 3 2 5 4 2 4 3 6];

HB2 = hatchedBar(y, 'HatchType',{'/','\','x','.','_','|','+','w','k','g'}, 'Horizontal','on');
HB2 = HB2.draw();
% Create legend for hatched bar chart
HB2 = HB2.legend({'A','B','C','D','E','F','G','H','I','J'}); 