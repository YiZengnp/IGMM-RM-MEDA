function metRes = ComputeMetrics(Population,PF,change)

    lastIGD = zeros(change+1,1);
    lastHV = zeros(change+1,1);
    lastSP = zeros(change+1,1);
    lastMS = zeros(change+1,1);
    for number = 1:change+1
        PopObj = Population(number,:).objs;
        Pareto = PF(number).PF;

        Fmax = max(Pareto, [], 1);
        Fmin = min(Pareto, [], 1);
        % degenerate case where Fmax=Fmin, for which Fmax is used.
        Fmax_min = Fmax - Fmin;
        Fmax_min(Fmax_min<1e-3) = max(Fmax(Fmax_min<1e-3), 1e-3); % just in case Fmax=0
        Pareto = (Pareto - Fmin)./Fmax_min;

        PopObj = (PopObj - Fmin)./Fmax_min;

        lastIGD(number) = IGD(PopObj,Pareto);
        lastHV(number) = HV(PopObj,Pareto);
        lastSP(number) = SP(PopObj);
        lastMS(number) = MS(PopObj,Pareto);
    end

    MIGD = mean(lastIGD);
    MHV = mean(lastHV);
    MSP = mean(lastSP);
    MMS = mean(lastMS);
    RIGD = sqrt(sum((lastIGD-MIGD).^2)/change);
    RHV = sqrt(sum((lastHV-MHV).^2)/change);

    metRes.MIGD = MIGD;
    metRes.MHV = MHV;
    metRes.MSP = MSP;
    metRes.MMS = MMS;
    metRes.RIGD = RIGD;
    metRes.RHV = RHV;
end