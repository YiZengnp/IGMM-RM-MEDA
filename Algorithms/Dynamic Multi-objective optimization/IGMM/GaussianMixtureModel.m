classdef GaussianMixtureModel < handle
    
    properties
        K
        epsilon
        priors
        mu
        sigma
        pix
    end
    
    methods
        function obj = GaussianMixtureModel(K,epsilon)
            obj.K = K;
            obj.epsilon = epsilon;
        end
        function initializeModel(obj,Data)
            D = size(Data,2);
            [Data_id,Centers] = kmeans(Data,obj.K); % 使用kmeans确定初始分类
            Data = Data';
            obj.mu = Centers';
            for k = 1:obj.K
                idtmp = find(Data_id==k);
                obj.priors(k) = length(idtmp);
                obj.sigma(:,:,k) = cov([Data(:,idtmp),Data(:,idtmp)]');
                obj.sigma(:,:,k) = obj.sigma(:,:,k) + 1e-5.*diag(ones(D,1));
            end
            obj.priors = obj.priors ./ sum(obj.priors);
            obj.EM(Data); % 再使用EM算法拟合GMM
        end
        function EM(obj,Data)
            [D,N] = size(Data);
            log_likelihood = -realmax;
            iter = 0;
            while true
                % E-step
                Pxi = zeros(N,obj.K);
                for k = 1:obj.K
                    Pxi(:,k) = GaussPDF(Data,obj.mu(:,k),obj.sigma(:,:,k));% Compute probability p(x|i)
                end
                for i = 1:N
                    obj.pix(i,:) = (obj.priors.*Pxi(i,:))./(sum(obj.priors.*Pxi(i,:))+realmin);% Compute posterior probability p(i|x)
                end
                E = sum(obj.pix);   % Compute cumulated posterior probability
                % M-step
                for k = 1:obj.K
                    obj.priors(k) = E(k) / N;   % Update the priors
                    obj.mu(:,k) = Data*obj.pix(:,k) / E(k); % Update the centers
                    covtmp = zeros(D,D);
                    for i = 1:N
                        covtmp = covtmp + (Data(:,i)-obj.mu(:,k))*(Data(:,i)-obj.mu(:,k))'.*obj.pix(i,k);
                    end
                    obj.sigma(:,:,k) = covtmp / E(k);   % Update the covariance matrices
                    obj.sigma(:,:,k) = obj.sigma(:,:,k) + 1e-5.*diag(ones(D,1));
                end
                % Stopping criterion
                for k = 1:obj.K
                    Pxi(:,k) = GaussPDF(Data,obj.mu(:,k), obj.sigma(:,:,k));% Compute the new probability p(x|i)
                end
                % Compute the log likelihood
                F = Pxi*obj.priors';
                F(F<realmin) = realmin;
                loglik = mean(log(F));
                if abs((loglik/log_likelihood)-1) < obj.epsilon
                    break;
                end
                log_likelihood = loglik;
                iter = iter+1;
            end
        end
        function incrementalUpdate(obj,Data)
            Data = Data';
            mu0 = obj.mu;
            sigma0 = obj.sigma;
            pix0 = obj.pix;
            N0 = size(pix0,1);
            [D,N] = size(Data);
            log_likelihood = -realmax;
            iter = 0;
            E0 = sum(pix0);% Compute cumulated posterior probability
            while true
                % E-step
                Pxi = zeros(N,obj.K);
                for k = 1:obj.K
                    Pxi(:,k) = GaussPDF(Data, obj.mu(:,k), obj.sigma(:,:,k));% Compute probability p(x|i)
                end
                Pix = zeros(N,obj.K);
                for i = 1:N
                    Pix(i,:) = (obj.priors.*Pxi(i,:))./(sum(obj.priors.*Pxi(i,:))+realmin);% Compute posterior probability p(i|x)
                end
                E = sum(Pix,1);% Compute cumulated posterior probability
                % M-step
                for k = 1:obj.K
                    obj.priors(k) = (E0(k)+E(k)) / (N0+N);% Update the priors
                    obj.mu(:,k) = (mu0(:,k).*E0(k) + Data*Pix(:,k)) / (E0(k)+E(k));% Update the centers
                    covtmp = zeros(D,D);
                    for i=1:N
                        covtmp = covtmp + (Data(:,i)-obj.mu(:,k))*(Data(:,i)-obj.mu(:,k))'.*Pix(i,k);% Update the covariance matrices
                    end
                    obj.sigma(:,:,k) = ((sigma0(:,:,k)+(mu0(:,k)-obj.mu(:,k))*(mu0(:,k)-obj.mu(:,k))').*E0(k) + covtmp) / (E0(k)+E(k));
                end
                % Stopping criterion
                for k=1:obj.K
                    Pxi(:,k) = GaussPDF(Data, obj.mu(:,k), obj.sigma(:,:,k));% Compute the new probability p(x|i)
                end
                % Compute the log likelihood
                F = Pxi*obj.priors';
                F(F<realmin) = realmin;
                loglik = mean(log(F));
                if abs((loglik/log_likelihood)-1) < obj.epsilon
                    break;
                end
                log_likelihood = loglik;
                iter = iter+1;
            end
            obj.pix = [pix0; Pix];% Update posterior probability vector
            for k=1:obj.K
                obj.sigma(:,:,k) = obj.sigma(:,:,k) + 1E-10.*diag(ones(D,1));
            end
        end
        function newData = generate(obj,N)
            D = size(obj.mu,1);
            SamplesN = round(obj.priors*N);
            difference = N - sum(SamplesN);
            if difference ~= 0
                [~,idx] = max(obj.priors);
                SamplesN(idx) = SamplesN(idx) + difference;
            end
            newData = [];
            for k = 1:obj.K
                sn = SamplesN(k);
                mutmp = obj.mu(:,k)';
                sigmatmp = obj.sigma(:,:,k);
                [evec,eval] = eig(sigmatmp);
                deig = diag(eval);
                if ~isreal(deig) || any(deig<0)
                    eval = abs(eval);
                end
                datatmp = randn(sn,D)*sqrt(eval)*evec' + mutmp;
                newData = [newData; datatmp];
            end
        end
    end
end

function prob = GaussPDF(Data,mu,sigma)
    [D,N] = size(Data);
    Data = Data' - repmat(mu',N,1);
    prob = sum((Data*pinv(sigma)).*Data, 2);
    prob = exp(-0.5*prob) / sqrt((2*pi)^D * (abs(det(sigma))+realmin));
end