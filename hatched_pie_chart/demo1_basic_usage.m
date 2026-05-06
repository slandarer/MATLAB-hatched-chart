X = [1 3 0.5 2.5 2];

% Create hatched pie chart object
HP = hatchedPie(X, 'HatchType',{'/','.','|','+','x'});
% Draw hatched pie chart
HP = HP.draw(); 


% Hatch Type
% ==========================================
% "/"                   —  Forward diagonal
% "\"                   —  Backward diagonal
% "_"/"-"               —  Horizontal
% "|"                   —  Vertical
% "+"                   —  Cross
% "x"                   —  Diagonal Cross
% "."                   —  Dot
% "w"/"W"/"white"       —  White
% "k"/"K"/"black"       —  Black
% "gray"/"grey"         —  Gray
% ==========================================