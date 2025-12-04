classdef DF9_nt10_taut20_p60_c100 < PROBLEM
% <multi> <real> <large/none> <dynamic>
% taut --- 20 --- Number of generations for static optimization
% nt   --- 10 --- Number of distinct steps
% preEvolution --- 60 --- Number of generations for static optimization
% change   --- 100 --- Number of distinct steps

%------------------------------- Copyright --------------------------------
% Copyright (c) 2024 BIMK Group. You are free to use the PlatEMO for
% research purposes. All publications which use this platform or any code
% in the platform should acknowledge the use of "PlatEMO" and reference "Ye
% Tian, Ran Cheng, Xingyi Zhang, and Yaochu Jin, PlatEMO: A MATLAB platform
% for evolutionary multi-objective optimization [educational forum], IEEE
% Computational Intelligence Magazine, 2017, 12(4): 73-87".
%--------------------------------------------------------------------------

	properties
        taut;       % Number of generations for static optimization
        nt;         % Number of distinct steps
        preEvolution;
        change;
        name;
    end
    methods
        %% Default settings of the problem
        function Setting(obj)
            [obj.taut,obj.nt,obj.preEvolution,obj.change] = obj.ParameterSet(20,10,60,100);
            obj.name = 'DF9';
            obj.N = 100;
            obj.M = 2;
            if isempty(obj.D); obj.D = 10; end
            obj.maxFE = obj.preEvolution + obj.change * obj.taut;
        end
        %% Generate points on the Pareto front
        function R = GetOptimum(obj,N)
            R = [];
        end
        %% Generate the image of Pareto front
        function R = GetPF(obj)
            R = GeneratePF(obj.name,obj.taut,obj.nt,obj.maxFE,obj.preEvolution);
        end
        %% Display a population in the objective space
        function DrawObj(obj,Population,gen)
            tempStream = RandStream('mlfg6331_64','Seed',2);
            if gen>0 && gen~=obj.maxFE
                color = rand(tempStream,1,3);
                if gen <= obj.preEvolution
                    EnvNo = 1;
                else
                    EnvNo = ceil((gen-obj.preEvolution)/obj.taut)+1;
                end
                t = 2*(1/obj.nt)*(EnvNo-1);
                Draw(Population{gen,2}.objs+t,'o','MarkerSize',5,'Marker','o','Markerfacecolor',sqrt(color),'Markeredgecolor',color,{'\it f\rm_1','\it f\rm_2',[]});
                Draw(obj.PF(EnvNo).PF+t,'-','LineWidth',1,'Color',color);
            elseif gen==obj.maxFE
                for i = 1:size(Population,1)
                    color = rand(tempStream,1,3);
                    if i==obj.preEvolution || (i>obj.preEvolution && mod(i-obj.preEvolution,obj.taut)==0)
                        if i <= obj.preEvolution
                            EnvNo = 1;
                        else
                            EnvNo = ceil((i-obj.preEvolution)/obj.taut)+1;
                        end
                        t = 2*(1/obj.nt)*(EnvNo-1);
                        Draw(Population{i,2}.objs+t,'o','MarkerSize',5,'Marker','o','Markerfacecolor',sqrt(color),'Markeredgecolor',color,{'\it f\rm_1','\it f\rm_2',[]});
                        Draw(obj.PF(EnvNo).PF+t,'-','LineWidth',1,'Color',color);
                    end
                end
            end
        end
    end
end