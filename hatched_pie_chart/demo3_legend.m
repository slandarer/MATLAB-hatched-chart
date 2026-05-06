X = [1 3 0.5 2.5 2];
explode = [0 1 0 5 0];

% Create hatched bar chart object with offset slices
HP = shadowPie(X, explode, 'HatchType',{'/','.','|','+','x'});
HP = HP.draw();

% Create legend
HP.legend({'AAA','BBB','CCC','DDD','EEE'}, 'FontSize',13, 'FontName','Cambria');



