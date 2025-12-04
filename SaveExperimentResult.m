clc
clear
warning("off")
cd(fileparts(mfilename('fullpath')));
addpath(genpath(cd));

excelname = 'test';

Algorithms = {...
    'IGMMRMMEDA', ...
    };
Problem = {'DF1','DF2','DF3','DF4','DF5','DF6','DF7','DF8','DF9','DF10','DF11','DF12','DF13','DF14'};
timeParameter = [
    5 5
    5 10
    5 20
    10 5
    10 10
    10 20];
preEvolution = 60;
change = 100;
D = '10';

repmax = 5;


nRow = 1 + length(Problem)*size(timeParameter,1) + 1 + 1;
nCol = 2 + length(Algorithms);
TableCellMIGD = cell(nRow,nCol);
TableCellMHV = cell(nRow,nCol);
TableCellMSP = cell(nRow,nCol);
TableCellMMS = cell(nRow,nCol);
TableCellRIGD = cell(nRow,nCol);
TableCellRHV = cell(nRow,nCol);


%% 处理表头
TableCellMIGD{1,1} = 'Problem';TableCellMIGD{1,2} = 'n_t,\tau_t';
TableCellMHV{1,1} = 'Problem';TableCellMHV{1,2} = 'n_t,\tau_t';
TableCellMSP{1,1} = 'Problem';TableCellMSP{1,2} = 'n_t,\tau_t';
TableCellMMS{1,1} = 'Problem';TableCellMMS{1,2} = 'n_t,\tau_t';
TableCellRIGD{1,1} = 'Problem';TableCellRIGD{1,2} = 'n_t,\tau_t';
TableCellRHV{1,1} = 'Problem';TableCellRHV{1,2} = 'n_t,\tau_t';
for cp = 1:length(Algorithms)
    TableCellMIGD{1,2+cp} = Algorithms{cp};
    TableCellMHV{1,2+cp} = Algorithms{cp};
    TableCellMSP{1,2+cp} = Algorithms{cp};
    TableCellMMS{1,2+cp} = Algorithms{cp};
    TableCellRIGD{1,2+cp} = Algorithms{cp};
    TableCellRHV{1,2+cp} = Algorithms{cp};
end


%% 处理表格内容
styleLocMIGD = [];styleLocMHV = [];styleLocMSP = [];styleLocMMS = [];styleLocRIGD = [];styleLocRHV = [];
signMIGD = repmat(struct('equal',0,'great',0,'less',0),1,length(Algorithms)-1);
signMHV = repmat(struct('equal',0,'great',0,'less',0),1,length(Algorithms)-1);
signMSP = repmat(struct('equal',0,'great',0,'less',0),1,length(Algorithms)-1);
signMMS = repmat(struct('equal',0,'great',0,'less',0),1,length(Algorithms)-1);
signRIGD = repmat(struct('equal',0,'great',0,'less',0),1,length(Algorithms)-1);
signRHV = repmat(struct('equal',0,'great',0,'less',0),1,length(Algorithms)-1);
rankMIGD = zeros(nRow-3,nCol-2);
rankMHV = zeros(nRow-3,nCol-2);
rankMSP = zeros(nRow-3,nCol-2);
rankMMS = zeros(nRow-3,nCol-2);
rankRIGD = zeros(nRow-3,nCol-2);
rankRHV = zeros(nRow-3,nCol-2);

rowidx = 1;
for p = 1:length(Problem)
    if strcmp(Problem{p},'DF10') ...
            || strcmp(Problem{p},'DF11') ...
            || strcmp(Problem{p},'DF12') ...
            || strcmp(Problem{p},'DF13') ...
            || strcmp(Problem{p},'DF14')
        M = '3';
    else
        M = '2';
    end
    for tp = 1:size(timeParameter,1)
        nt = timeParameter(tp,1);
        ft = timeParameter(tp,2);
        pro_name = sprintf('%s_nt%02d_taut%02d_p%d_c%d',Problem{p},nt,ft,preEvolution,change);
        AlgCompare = cell(1,length(Algorithms));
        MIGDmean = zeros(1,length(Algorithms));MIGDstd = zeros(1,length(Algorithms));
        MHVmean = zeros(1,length(Algorithms));MHVstd = zeros(1,length(Algorithms));
        MSPmean = zeros(1,length(Algorithms));MSPstd = zeros(1,length(Algorithms));
        MMSmean = zeros(1,length(Algorithms));MMSstd = zeros(1,length(Algorithms));
        RIGDmean = zeros(1,length(Algorithms));RIGDstd = zeros(1,length(Algorithms));
        RHVmean = zeros(1,length(Algorithms));RHVstd = zeros(1,length(Algorithms));
        for cp = 1:length(Algorithms)
            alg_name = Algorithms{cp};

            repMIGD = zeros(repmax,1);
            repMHV = zeros(repmax,1);
            repMSP = zeros(repmax,1);
            repMMS = zeros(repmax,1);
            repRIGD = zeros(repmax,1);
            repRHV = zeros(repmax,1);
            for rep = 1:repmax
                dataname = [pwd,'\Data\',alg_name,'\',alg_name,'_',pro_name,'_M',M,'_D',D,'_',num2str(rep),'.mat'];
                metricdata = load(dataname, 'metric').metric;
                repMIGD(rep) = metricdata.MIGD;
                repMHV(rep) = metricdata.MHV;
                repMSP(rep) = metricdata.MSP;
                repMMS(rep) = metricdata.MMS;
                repRIGD(rep) = metricdata.RIGD;
                repRHV(rep) = metricdata.RHV;
            end
            AlgCompare{cp}.MIGD = repMIGD;MIGDmean(cp) = mean(repMIGD);MIGDstd(cp) = std(repMIGD);
            AlgCompare{cp}.MHV = repMHV;MHVmean(cp) = mean(repMHV);MHVstd(cp) = std(repMHV);
            AlgCompare{cp}.MSP = repMSP;MSPmean(cp) = mean(repMSP);MSPstd(cp) = std(repMSP);
            AlgCompare{cp}.MMS = repMMS;MMSmean(cp) = mean(repMMS);MMSstd(cp) = std(repMMS);
            AlgCompare{cp}.RIGD = repRIGD;RIGDmean(cp) = mean(repRIGD);RIGDstd(cp) = std(repRIGD);
            AlgCompare{cp}.RHV = repRHV;RHVmean(cp) = mean(repRHV);RHVstd(cp) = std(repRHV);
        end
        % 第一、二列
        rowidx = rowidx+1;
        TableCellMIGD{rowidx,1} = Problem{p};TableCellMIGD{rowidx,2} = sprintf('%d,%d',nt,ft);
        TableCellMHV{rowidx,1} = Problem{p};TableCellMHV{rowidx,2} = sprintf('%d,%d',nt,ft);
        TableCellMSP{rowidx,1} = Problem{p};TableCellMSP{rowidx,2} = sprintf('%d,%d',nt,ft);
        TableCellMMS{rowidx,1} = Problem{p};TableCellMMS{rowidx,2} = sprintf('%d,%d',nt,ft);
        TableCellRIGD{rowidx,1} = Problem{p};TableCellRIGD{rowidx,2} = sprintf('%d,%d',nt,ft);
        TableCellRHV{rowidx,1} = Problem{p};TableCellRHV{rowidx,2} = sprintf('%d,%d',nt,ft);
        % 第三到最后一列的原始数据
        for cp = 1:length(Algorithms)
            if repmax==1
                MIGDstr = sprintf('%.4e',MIGDmean(cp));
                MHVstr = sprintf('%.4e',MHVmean(cp));
                MSPstr = sprintf('%.4e',MSPmean(cp));
                MMSstr = sprintf('%.4e',MMSmean(cp));
                RIGDstr = sprintf('%.4e',RIGDmean(cp));
                RHVstr = sprintf('%.4e',RHVmean(cp));
            else
                MIGDstr = sprintf('%.4e (%.2e)',MIGDmean(cp),MIGDstd(cp));
                MHVstr = sprintf('%.4e (%.2e)',MHVmean(cp),MHVstd(cp));
                MSPstr = sprintf('%.4e (%.2e)',MSPmean(cp),MSPstd(cp));
                MMSstr = sprintf('%.4e (%.2e)',MMSmean(cp),MMSstd(cp));
                RIGDstr = sprintf('%.4e (%.2e)',RIGDmean(cp),RIGDstd(cp));
                RHVstr = sprintf('%.4e (%.2e)',RHVmean(cp),RHVstd(cp));
            end
            MIGDstr = strrep(strrep(MIGDstr,'e-0','e-'),'e+0','e+');
            MHVstr = strrep(strrep(MHVstr,'e-0','e-'),'e+0','e+');
            MSPstr = strrep(strrep(MSPstr,'e-0','e-'),'e+0','e+');
            MMSstr = strrep(strrep(MMSstr,'e-0','e-'),'e+0','e+');
            RIGDstr = strrep(strrep(RIGDstr,'e-0','e-'),'e+0','e+');
            RHVstr = strrep(strrep(RHVstr,'e-0','e-'),'e+0','e+');
            % Calculate the statistical test results
            if cp<length(Algorithms)
                diff1 = ranksum(AlgCompare{cp}.MIGD,AlgCompare{end}.MIGD) < 0.05;
                if ~diff1 || MIGDmean(cp)==MIGDmean(end)
                    MIGDstr = [MIGDstr,' ='];signMIGD(cp).equal = signMIGD(cp).equal+1;
                elseif MIGDmean(cp)<MIGDmean(end)%比小
                    MIGDstr = [MIGDstr,' +'];signMIGD(cp).great = signMIGD(cp).great+1;
                else
                    MIGDstr = [MIGDstr,' -'];signMIGD(cp).less = signMIGD(cp).less+1;
                end
                diff1 = ranksum(AlgCompare{cp}.MHV,AlgCompare{end}.MHV) < 0.05;
                if ~diff1 || MHVmean(cp)==MHVmean(end)
                    MHVstr = [MHVstr,' ='];signMHV(cp).equal = signMHV(cp).equal+1;
                elseif MHVmean(cp)>MHVmean(end)%比大
                    MHVstr = [MHVstr,' +'];signMHV(cp).great = signMHV(cp).great+1;
                else
                    MHVstr = [MHVstr,' -'];signMHV(cp).less = signMHV(cp).less+1;
                end
                diff1 = ranksum(AlgCompare{cp}.MSP,AlgCompare{end}.MSP) < 0.05;
                if ~diff1 || MSPmean(cp)==MSPmean(end)
                    MSPstr = [MSPstr,' ='];signMSP(cp).equal = signMSP(cp).equal+1;
                elseif MSPmean(cp)<MSPmean(end)%比小
                    MSPstr = [MSPstr,' +'];signMSP(cp).great = signMSP(cp).great+1;
                else
                    MSPstr = [MSPstr,' -'];signMSP(cp).less = signMSP(cp).less+1;
                end
                diff1 = ranksum(AlgCompare{cp}.MMS,AlgCompare{end}.MMS) < 0.05;
                if ~diff1 || MMSmean(cp)==MMSmean(end)
                    MMSstr = [MMSstr,' ='];signMMS(cp).equal = signMMS(cp).equal+1;
                elseif MMSmean(cp)>MMSmean(end)%比大
                    MMSstr = [MMSstr,' +'];signMMS(cp).great = signMMS(cp).great+1;
                else
                    MMSstr = [MMSstr,' -'];signMMS(cp).less = signMMS(cp).less+1;
                end
                diff1 = ranksum(AlgCompare{cp}.RIGD,AlgCompare{end}.RIGD) < 0.05;
                if ~diff1 || RIGDmean(cp)==RIGDmean(end)
                    RIGDstr = [RIGDstr,' ='];signRIGD(cp).equal = signRIGD(cp).equal+1;
                elseif RIGDmean(cp)<RIGDmean(end)%比小
                    RIGDstr = [RIGDstr,' +'];signRIGD(cp).great = signRIGD(cp).great+1;
                else
                    RIGDstr = [RIGDstr,' -'];signRIGD(cp).less = signRIGD(cp).less+1;
                end
                diff1 = ranksum(AlgCompare{cp}.RHV,AlgCompare{end}.RHV) < 0.05;
                if ~diff1 || RHVmean(cp)==RHVmean(end)
                    RHVstr = [RHVstr,' ='];signRHV(cp).equal = signRHV(cp).equal+1;
                elseif RHVmean(cp)<RHVmean(end)%比小
                    RHVstr = [RHVstr,' +'];signRHV(cp).great = signRHV(cp).great+1;
                else
                    RHVstr = [RHVstr,' -'];signRHV(cp).less = signRHV(cp).less+1;
                end
            end
            % 保存结果到表格
            TableCellMIGD{rowidx,2+cp} = MIGDstr;
            TableCellMHV{rowidx,2+cp} = MHVstr;
            TableCellMSP{rowidx,2+cp} = MSPstr;
            TableCellMMS{rowidx,2+cp} = MMSstr;
            TableCellRIGD{rowidx,2+cp} = RIGDstr;
            TableCellRHV{rowidx,2+cp} = RHVstr;
        end
        % Highlight the best metric value
        [~,best] = min(MIGDmean);styleLocMIGD = [styleLocMIGD;rowidx-1,1+best];
        [~,best] = max(MHVmean);styleLocMHV = [styleLocMHV;rowidx-1,1+best];
        [~,best] = min(MSPmean);styleLocMSP = [styleLocMSP;rowidx-1,1+best];
        [~,best] = max(MMSmean);styleLocMMS = [styleLocMMS;rowidx-1,1+best];
        [~,best] = min(RIGDmean);styleLocRIGD = [styleLocRIGD;rowidx-1,1+best];
        [~,best] = min(RHVmean);styleLocRHV = [styleLocRHV;rowidx-1,1+best];
        % 平均排名
        rankMIGD(rowidx-1,:) = tiedrank(MIGDmean);
        rankMHV(rowidx-1,:) = tiedrank(-MHVmean);
        rankMSP(rowidx-1,:) = tiedrank(MSPmean);
        rankMMS(rowidx-1,:) = tiedrank(-MMSmean);
        rankRIGD(rowidx-1,:) = tiedrank(RIGDmean);
        rankRHV(rowidx-1,:) = tiedrank(RHVmean);
    end
end


%% 处理表尾
rowidx = rowidx+1;
TableCellMIGD{rowidx,1} = '+/-/=';TableCellMIGD{rowidx,2} = '';TableCellMIGD{rowidx,end} = '';
TableCellMHV{rowidx,1} = '+/-/=';TableCellMHV{rowidx,2} = '';TableCellMHV{rowidx,end} = '';
TableCellMSP{rowidx,1} = '+/-/=';TableCellMSP{rowidx,2} = '';TableCellMSP{rowidx,end} = '';
TableCellMMS{rowidx,1} = '+/-/=';TableCellMMS{rowidx,2} = '';TableCellMMS{rowidx,end} = '';
TableCellRIGD{rowidx,1} = '+/-/=';TableCellRIGD{rowidx,2} = '';TableCellRIGD{rowidx,end} = '';
TableCellRHV{rowidx,1} = '+/-/=';TableCellRHV{rowidx,2} = '';TableCellRHV{rowidx,end} = '';
for cp = 1:length(Algorithms)-1
    TableCellMIGD{rowidx,2+cp} = sprintf('%d/%d/%d',signMIGD(cp).great,signMIGD(cp).less,signMIGD(cp).equal);
    TableCellMHV{rowidx,2+cp} = sprintf('%d/%d/%d',signMHV(cp).great,signMHV(cp).less,signMHV(cp).equal);
    TableCellMSP{rowidx,2+cp} = sprintf('%d/%d/%d',signMSP(cp).great,signMSP(cp).less,signMSP(cp).equal);
    TableCellMMS{rowidx,2+cp} = sprintf('%d/%d/%d',signMMS(cp).great,signMMS(cp).less,signMMS(cp).equal);
    TableCellRIGD{rowidx,2+cp} = sprintf('%d/%d/%d',signRIGD(cp).great,signRIGD(cp).less,signRIGD(cp).equal);
    TableCellRHV{rowidx,2+cp} = sprintf('%d/%d/%d',signRHV(cp).great,signRHV(cp).less,signRHV(cp).equal);
end
rowidx = rowidx+1;
TableCellMIGD{rowidx,1} = 'AvgRank';TableCellMIGD{rowidx,2} = '';
TableCellMHV{rowidx,1} = 'AvgRank';TableCellMHV{rowidx,2} = '';
TableCellMSP{rowidx,1} = 'AvgRank';TableCellMSP{rowidx,2} = '';
TableCellMMS{rowidx,1} = 'AvgRank';TableCellMMS{rowidx,2} = '';
TableCellRIGD{rowidx,1} = 'AvgRank';TableCellRIGD{rowidx,2} = '';
TableCellRHV{rowidx,1} = 'AvgRank';TableCellRHV{rowidx,2} = '';
for cp = 1:length(Algorithms)
    TableCellMIGD{rowidx,2+cp} = sprintf('%.2f',round(mean(rankMIGD(:,cp)),2));
    TableCellMHV{rowidx,2+cp} = sprintf('%.2f',round(mean(rankMHV(:,cp)),2));
    TableCellMSP{rowidx,2+cp} = sprintf('%.2f',round(mean(rankMSP(:,cp)),2));
    TableCellMMS{rowidx,2+cp} = sprintf('%.2f',round(mean(rankMMS(:,cp)),2));
    TableCellRIGD{rowidx,2+cp} = sprintf('%.2f',round(mean(rankRIGD(:,cp)),2));
    TableCellRHV{rowidx,2+cp} = sprintf('%.2f',round(mean(rankRHV(:,cp)),2));
end


%% 保存Excel
sheetname = 'MIGD';filename = sprintf('%s\\Excel\\%s_%s.xlsx',pwd,excelname,sheetname);
table2excel(filename,sheetname,TableCellMIGD,styleLocMIGD,length(Algorithms))
pause(0.1)
sheetname = 'MHV';filename = sprintf('%s\\Excel\\%s_%s.xlsx',pwd,excelname,sheetname);
table2excel(filename,sheetname,TableCellMHV,styleLocMHV,length(Algorithms))
pause(0.1)
sheetname = 'MSP';filename = sprintf('%s\\Excel\\%s_%s.xlsx',pwd,excelname,sheetname);
table2excel(filename,sheetname,TableCellMSP,styleLocMSP,length(Algorithms))
pause(0.1)
sheetname = 'MMS';filename = sprintf('%s\\Excel\\%s_%s.xlsx',pwd,excelname,sheetname);
table2excel(filename,sheetname,TableCellMMS,styleLocMMS,length(Algorithms))
pause(0.1)
sheetname = 'RIGD';filename = sprintf('%s\\Excel\\%s_%s.xlsx',pwd,excelname,sheetname);
table2excel(filename,sheetname,TableCellRIGD,styleLocRIGD,length(Algorithms))
pause(0.1)
sheetname = 'RHV';filename = sprintf('%s\\Excel\\%s_%s.xlsx',pwd,excelname,sheetname);
table2excel(filename,sheetname,TableCellRHV,styleLocRHV,length(Algorithms))



%% 保存Tex
sheetname = 'MIGD';filename = sprintf('%s\\Tex\\%s_%s.tex',pwd,excelname,sheetname);
table2tex(filename,TableCellMIGD,styleLocMIGD,nRow-3,length(Algorithms))
pause(0.1)
sheetname = 'MHV';filename = sprintf('%s\\Tex\\%s_%s.tex',pwd,excelname,sheetname);
table2tex(filename,TableCellMHV,styleLocMHV,nRow-3,length(Algorithms))
pause(0.1)
sheetname = 'MSP';filename = sprintf('%s\\Tex\\%s_%s.tex',pwd,excelname,sheetname);
table2tex(filename,TableCellMSP,styleLocMSP,nRow-3,length(Algorithms))
pause(0.1)
sheetname = 'MMS';filename = sprintf('%s\\Tex\\%s_%s.tex',pwd,excelname,sheetname);
table2tex(filename,TableCellMMS,styleLocMMS,nRow-3,length(Algorithms))
pause(0.1)
sheetname = 'RIGD';filename = sprintf('%s\\Tex\\%s_%s.tex',pwd,excelname,sheetname);
table2tex(filename,TableCellRIGD,styleLocRIGD,nRow-3,length(Algorithms))
pause(0.1)
sheetname = 'RHV';filename = sprintf('%s\\Tex\\%s_%s.tex',pwd,excelname,sheetname);
table2tex(filename,TableCellRHV,styleLocRHV,nRow-3,length(Algorithms))








% ------------------ PlatEMO ------------------
%% Save the table to Excel
function table2excel(filename,sheetname,Data,styleLoc,nA)
    [x,y] = size(Data);
    % Convert the indices to Excel cell number
    function range = getRange(varargin)
        if nargin == 2
            range = num2str(varargin{1});
            while varargin{2} > 0
                range = [char(65+mod(varargin{2}-1,26)),range];
                varargin{2} = floor((varargin{2}-1)/26);
            end
        else
            range = [getRange(varargin{1:2}),':',getRange(varargin{3:4})];
        end
    end
    % Open the file and get the sheet
    try
        Excel = actxGetRunningServer('Excel.Application');
    catch
        Excel = actxserver('Excel.Application');
    end
    if exist(filename,'file')
        delete(filename);
    end
    Workbook = invoke(Excel.Workbooks,'Add');
    Workbook.SaveAs(filename);
    Sheet = Workbook.ActiveSheet;
    Sheet.Name = sheetname;
    % Set the column width
    head = y - nA;
    Sheet.Range(getRange(1,1,x,1)).ColumnWidth = 10;
    if head >= 2
        Sheet.Range(getRange(1,2,x,head)).ColumnWidth = 6;
    end
    Sheet.Range(getRange(1,head+1,x,y)).ColumnWidth = 22;
    % Initialize the cells
    Range = Sheet.Range(getRange(1,1,x,y));
    Range.HorizontalAlignment = 3;
    Range.Font.Name = 'Times New Roman';
    % 注释掉这部分表示不合并单元格
    % if strcmp(Data{x,1},'+/-/=')
    %     Sheet.Range(getRange(x,1,x,head)).Merge;
    %     Sheet.Range(getRange(x,1,x,y)).NumberFormat = '@';
    % end
    % Set the font color
    for i = 1 : size(styleLoc,1)
        Sheet.Range(getRange(styleLoc(i,1)+1,styleLoc(i,2)+1)).Font.Color = 15282995;
    end
    % Write the data
    Range.Value = Data;
    % Set the border and merge the cells
    Range.Borders.LineStyle = 1;
    for i = 2 : x
        if isempty(Data{i,1})
            Sheet.Rows.Item(i-1).Borders.Item(4).Linestyle = 0;
            Sheet.Rows.Item(i).Borders.Item(3).Linestyle   = 0;
            Sheet.Range(getRange(i-1,1,i,1)).Merge;
        end
    end
    % Close the file
    Workbook.Save;
    Workbook.Close;
    Excel.Quit;
    Excel.delete;
end
%% Save the table to TeX
function table2tex(filename,Data,styleLoc,nP,nA)
    % Convert the data
    mainData = Data(2:nP+1,end-nA+1:end);
    mainData = regexprep(mainData,'+$','$+$');
    mainData = regexprep(mainData,'-$','$-$');
    mainData = regexprep(mainData,'=$','$\\approx$');
    for i = 1 : size(styleLoc,1)
        mainData{styleLoc(i,1),styleLoc(i,2)-(size(Data,2)-nA-1)} = ['\hl{',mainData{styleLoc(i,1),styleLoc(i,2)-(size(Data,2)-nA-1)},'}'];
    end
    Data(2:nP+1,end-nA+1:end) = mainData;
    % Data(end,1)          = regexprep(Data(end,1),'^\+/\-/=$',['\\multicolumn{',num2str(size(Data,2)-nA),'}{c}{$+/-/\\approx$}']);
    Data(end-1,1)          = regexprep(Data(end-1,1),'^\+/\-/=$',['\\multicolumn{',num2str(size(Data,2)-nA),'}{c}{$+/-/\\approx$}']);
    Data(end,1)          = regexprep(Data(end,1),'AvgRank$',['\\multicolumn{',num2str(size(Data,2)-nA),'}{c}{AvgRank}']);
    Data(1,2:end-nA)     = strcat('$',Data(1,2:end-nA),'$');
    Data(1,end-nA+1:end) = regexprep(Data(1,end-nA+1:end),'_','\\_');
    noEmpty = ~cellfun(@isempty,Data(:,1));
    for i = 2 : nP+1
        if noEmpty(i)
            Data{i,1} = sprintf('\\multirow{%d}{*}{%s}',find([noEmpty(i+1:end);true],1),Data{i,1});
        end
    end
    % Generate the TeX code
    Code = eval(sprintf('strcat(%s)',strjoin(arrayfun(@(S)num2str(S,'Data(:,%d)'),1:size(Data,2),'UniformOutput',false),',''&'',')));
    Code = strcat(Code,'\\');
    % 倒数第二行的最后一列空单元格也要删掉
    if ~isempty(regexp(Code{end-1,1},'^\\multicolumn','once'))
        temp = strfind(Code{end-1,1},'&');
        Code{end-1,1}(temp(1:size(Data,2)-nA-1)) = [];
    end
    if ~isempty(regexp(Code{end,1},'^\\multicolumn','once'))
        temp = strfind(Code{end,1},'&');
        Code{end,1}(temp(1:size(Data,2)-nA-1)) = [];
    end
    noEmpty = find(noEmpty);
    for i = 3 : length(noEmpty)
        Code = [Code(1:noEmpty(i)+i-4);'\hline';Code(noEmpty(i)+i-3:end)];
    end
    Code = ['\documentclass[journal]{IEEEtran}'
            '\usepackage{multirow,booktabs,color,soul,threeparttable}'
            '\definecolor{hl}{rgb}{0.75,0.75,0.75}'
            '\sethlcolor{hl}'
            '\begin{document}'
            '\begin{table*}[htbp]'
            '\renewcommand{\arraystretch}{1.2}'
            '\centering'
            '\caption{No Title}'
            ['\begin{tabular}{',repmat('c',1,size(Data,2)),'}']
            '\toprule'
            Code(1)
            '\midrule'
            Code(2:end)
            '\bottomrule'
            '\end{tabular}'
            '\label{No Label}'
            '\end{table*}'
            '\end{document}'];
    fid = fopen(filename,'wt');
    for i = 1 : length(Code)
        fprintf(fid,'%s\n',Code{i});
    end
    fclose(fid);
end