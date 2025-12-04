function [MergeDec] = PopInit(Population,model,boundary)
% Population initialization

    N = length(Population);

    % Generate preidctive individuals
    PredictiveDec = model.generate(N);
    PredictiveDec = RepairBounary(PredictiveDec,boundary);
    
    % Generate mutated individuals
    PopDec = Population.decs;
    [N,D] = size(PopDec);
    eta_m = 20;
    noise = zeros(N,D);
    for i = 1:N
        for j = 1:D
            r = rand();
            if r < 0.5
                noise(i,j) = (2*r)^(1/(eta_m+1))-1;
            else
                noise(i,j) = 1-(2*(1-r))^(1/(eta_m+1));
            end
        end
    end
    MutatedDec = PopDec + noise;
    MutatedDec = RepairBounary(MutatedDec,boundary);

    % Merge
    delta = 0.6;
    Np = floor(delta*N);
    Nm = N - Np;
    MergeDec = [PredictiveDec(randperm(N,Np),:); MutatedDec(randperm(N,Nm),:)];

end

