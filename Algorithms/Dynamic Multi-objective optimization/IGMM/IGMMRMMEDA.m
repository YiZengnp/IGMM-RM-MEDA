classdef IGMMRMMEDA < ALGORITHM
% <multi> <real/integer/label/binary/permutation> <constrained/none> <dynamic>

    methods
        function main(Alg,Pro)
            preEvolution = Pro.preEvolution;
            nt = Pro.nt;
            ft = Pro.taut;
            maxgen = Pro.maxFE;
            N = Pro.N;
            D = Pro.D;
            Algorithm = [class(Alg) '_func'];
            Problem = Pro.name;
            [IniPopulation,boundary,N,M] = Individual(Problem,ft,nt,1,N,D,preEvolution);
            Population = feval(Algorithm,Problem,IniPopulation,boundary,N,D,M,maxgen,ft,nt,preEvolution);
            Alg.CalMetricAndSaveResult(Population);
        end
    end
end


function Population = IGMMRMMEDA_func(Problem,Population,boundary,N,D,M,maxgen,ft,nt,preEvolution)
    % Initialization
    [gen,number] = deal(1,1);
    % RMMEDA
    Population(number,:) = RMMEDA(Problem,ft,nt,gen,N,D,preEvolution,Population(number,:),boundary);
    % Optimization
    while maxgen>gen
        % change detection
        change = ChangeDetection(Population,Problem,ft,nt,gen,D,preEvolution);
        if change==1
            fprintf(' %d',number);
            X_train = DataAug(Population(number, :),boundary);
            if number==1
                [K,epsilon] = deal(10,1e-2);
                model = GaussianMixtureModel(K,epsilon);
                model.initializeModel(X_train);
            else
                model.incrementalUpdate(X_train);
            end
            MergeDec = PopInit(Population(number,:),model,boundary);
            Population(number+1,:) = Individual(Problem,ft,nt,gen,[],D,preEvolution,MergeDec);
            number = number+1;
        end
        % SMOEA
        Population(number,:) = RMMEDA(Problem,ft,nt,gen,N,D,preEvolution,Population(number,:),boundary);
        gen = gen + 1;
    end
end