function change = ChangeDetection(Population,Problem,ft,nt,gen,D,preEvolution)
    % Dectect the change
    % Dec = Population.decs;
    % [Current,~] = Individual(Problem,ft,nt,gen,[],D,preEvolution,Dec);
    % obj1 = Population.objs;
    % obj2 = Current.objs;
    % change = mean(sum(abs(obj1-obj2),2));
    if gen>=preEvolution && mod((gen-preEvolution),ft)==0
        change = 1;
    else
        change = 0;
    end
end