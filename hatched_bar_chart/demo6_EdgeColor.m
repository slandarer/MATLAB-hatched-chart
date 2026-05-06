y=[2 2 3 2 5; 2 5 6 2 5; 9 8 9 2 5];

HB = hatchedBar(y, 'HatchType',{'/','\','.','_','+'}, 'Horizontal','on');
HB = HB.draw();
HB = HB.legend({'AAAAAAA','BBBBBBB','CCCCCCC','DDDDDDD','EEEEEEE'},'FontName','Cambria','FontSize',11);

% 修饰阴影变成红色并加粗
% Change the hatch pattern (barShadow) to red and make it thick
hatchHdl = findobj('Tag','barShadow');
for i = 1:length(hatchHdl)
    if isa(hatchHdl(i),'matlab.graphics.chart.primitive.Line')
        hatchHdl(i).Color = [.8,.6,.6];
        hatchHdl(i).LineWidth = 1;
    else
        hatchHdl(i).MarkerFaceColor = [.8,.6,.6];
        hatchHdl(i).SizeData=5;
    end
end

% 修饰框变为蓝色并加粗
% Make bar edge thick and blue
boxHdl = findobj('Tag','barBox');
for i = 1:length(boxHdl)
    boxHdl(i).EdgeColor = [.3,.3,.8];
    boxHdl(i).LineWidth = 2;
end

% 图例框加粗并变成绿色
% Make legend edge thick and green
% Make the face green
lgdBox = findobj('Tag','lgdBox');
lgdBox.LineWidth = 1.3;
lgdBox.EdgeColor = [.1,.3,.1];
lgdBox.FaceColor = [173,189,163]./255;