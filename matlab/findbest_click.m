function [bestalpha, bestlambda, Posterior_pred] = findbest_click(Posterior_Bayesian, Posterior_hat, Prior, Spec, Click, Alpha, Lambda)

Loss = zeros(length(Alpha),length(Lambda));

for t = 1:length(Alpha)
    for l = 1:length(Lambda)
        alpha = Alpha(t);
        lambda = Lambda(l);

        loss = 0;
        alpha_mat = ones(length(Spec), width(Spec));
        mapping = containers.Map({'A','B','C','D','E'},1:5);
        for i = 1:length(alpha_mat)
            columidx = mapping(Click{i});
            alpha_mat(i, columidx) = alpha;
        end

        %compute prediction
        Posterior_pred = Posterior_Bayesian .* alpha_mat;
        Posterior_pred = 100 .* Posterior_pred ./ sum(Posterior_pred,2);
        Posterior_pred = lambda .* Posterior_pred + (1-lambda) .* Prior;

        ratio = log(Posterior_hat ./ Posterior_pred);
        ratio(isinf(ratio))=0;
        result = Posterior_hat.* ratio;
        for n = 1:length(unique(Spec,'rows'))
            values = unique(Spec,'rows');
            spec = values(n,:);
            idx = logical(prod(Spec==spec,2));
            loss = loss + sum(result(idx,:), 'all') / height(result(idx,:)) / length(unique(Spec,'rows'));
            % this reweighting is to make sure each state space complexity
            % has the same weight, and each prior-diagnosticity pair within
            % each state space also has the same weight
        end
        Loss(t,l) = Loss(t,l) + loss;
    end
end


minloss = min(Loss(:));
index = find(Loss==minloss);
[row,col] = ind2sub([length(Alpha),length(Lambda)],index);
bestalpha = Alpha(row);
bestalpha_mat = ones(length(Spec), width(Spec));
mapping = containers.Map({'A','B','C','D','E'},1:5);
for i = 1:length(bestalpha_mat)
    columidx = mapping(Click{i});
    bestalpha_mat(i, columidx) = bestalpha;
end
bestlambda = Lambda(col);

Posterior_pred = Posterior_Bayesian .* bestalpha_mat;
Posterior_pred = 100 .* Posterior_pred ./ sum(Posterior_pred,2);
Posterior_pred = bestlambda .* Posterior_pred + (1-bestlambda) .* Prior;