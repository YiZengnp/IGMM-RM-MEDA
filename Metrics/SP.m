function score = SP(PopObj)
    if isempty(PopObj)
        score = nan;
    else
        Distance = pdist2(PopObj,PopObj,'cityblock');
        Distance(logical(eye(size(Distance,1)))) = inf;
        score = std(min(Distance,[],2));
    end
end