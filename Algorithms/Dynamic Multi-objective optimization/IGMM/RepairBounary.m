function [PopDec] = RepairBounary(PopDec,boundary)
% Repair data boundary

    N = size(PopDec,1);
    xmax = max(PopDec);
    xmin = min(PopDec);

    lower = repmat(boundary.lower,N,1);
    upper = repmat(boundary.upper,N,1);
    
    boundaryScale = (PopDec-xmin)./repmat(xmax-xmin,N,1);
    scaleDecTemp = boundaryScale.*(upper-lower)+lower;
    invalid = PopDec<lower|PopDec>upper;
    PopDec(invalid) = scaleDecTemp(invalid);

end

