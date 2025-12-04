clc
clear
warning("off")
cd(fileparts(mfilename('fullpath')));
addpath(genpath(cd));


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

repmax = 30;
reps = 1:repmax;

Pool = {};
for cp = 1:length(Algorithms)
    alg_name = Algorithms{cp};
    ALG = str2func(alg_name);
    for tp = 1:size(timeParameter,1)
        nt = timeParameter(tp,1);
        ft = timeParameter(tp,2);
        for p = 1:length(Problem)
            if strcmp(Problem{p},'DF10') ...
                    || strcmp(Problem{p},'DF11') ...
                    || strcmp(Problem{p},'DF12') ...
                    || strcmp(Problem{p},'DF13') ...
                    || strcmp(Problem{p},'DF14')
                N = '105';
                M = '3';
            else
                N = '100';
                M = '2';
            end
            pro_name = [Problem{p} '_nt' num2str(nt,'%02d') '_taut' num2str(ft,'%02d') '_p' num2str(preEvolution) '_c' num2str(change)];
            PRO = str2func(pro_name);
            for rep = reps
                fname = sprintf("%s\\Data\\%s\\%s_%s_M%s_D%s_%d.mat",pwd,alg_name,alg_name,pro_name,M,D,rep);
                if ~isfile(fname)
                    parms_input = {'algorithm',ALG,'problem',PRO,'run',rep};
                    Pool = cat(1,Pool,parms_input);
                end
            end
        end
    end
end


% par_mode = true;    % 并行
par_mode = false;   % 串行

if par_mode
    myCluster = parcluster('local');
    myCluster.NumWorkers = 10;
    parpool(myCluster,myCluster.NumWorkers)
    parfor k = 1:size(Pool,1)
        platemo(Pool{k,:})
    end
    delete(gcp);
else
    for k = 1:size(Pool,1)
        platemo(Pool{k,:})
    end
end