function [X_train] = DataAug(Population,boundary)
% Data augmentation

    PopDec = Population.decs;
    [N,D] = size(PopDec);
    PopDec = sort(PopDec, 'ascend');

    
    % PCA映射
    [V,S] = pca(PopDec);


    % 从特征子空间采样数据
    gamma = 2;
    X_tmp = [];
    for k = 1:gamma
        Dec_tmp = zeros(N,D);
        for i = 1:size(S,1)
            for j = 1:size(S,2)
                u = rand();
                l = floor(u*(N-1))+1;
                Dec_tmp(i,j) = S(l,j) + rand() * (S(l,j)-S(l+1,j));
            end
        end
        X_tmp = [X_tmp; Dec_tmp];
    end
    X_pca = X_tmp * V' + mean(PopDec);
    X_pca = RepairBounary(X_pca,boundary);
    

    % 扰动决策空间的数据
    Dec = zeros(N,D);
    for i = 1: N
        for j = 1: D
            u = rand;
            l = floor(u * (N - 1)) + 1;
            Dec(i, j) = PopDec(l, j) + rand * (PopDec(l, j) - PopDec(l + 1, j));
        end
    end

    % 合并两部分数据
    X_train = [X_pca; Dec];
end

