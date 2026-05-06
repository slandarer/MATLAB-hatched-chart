% demo1
y = [2 2 3 2 5; 2 5 6 2 5; 9 8 9 2 5];

% Create hatched bar chart object
HB = hatchedBar(y, 'HatchType',{'/','\','.','_','x'}, 'Horizontal','off');
% Draw hatched bar chart
HB = HB.draw();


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