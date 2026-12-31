function [agent] = initial_iteration(agent,nf)
% This a new function to initial the property at the beginning of each iteration
global MESSAGES PARAM ENV_DATA N_IT
if PARAM.GRASS_INTERVAL>0 && mod(N_IT,PARAM.GRASS_INTERVAL)==0
    mask=ENV_DATA.fertile;
    ENV_DATA.food(mask)=min(PARAM.GRASS_CAP,ENV_DATA.food(mask)+1);
end

%% update the alphaWolf.population of wolf pack for each iteration
for m = 1:length(agent)
    currAgent = agent{m};
    if isa(currAgent,'alphaWolf')
        count = 0;
        for n = 1:length(agent)
            if isa(agent{n},'wolf') & agent{n}.packNo == m & MESSAGES.atype(n) ~= 0
                count = count + 1;
            end
        end
        currAgent.population = count;
        agent{m} = currAgent;
    end
end


%% updatet alphaWolf.range at the beginning of each iteration
for m = 1:length(agent)
    currAgent = agent{m};
    if isa(currAgent,'alphaWolf')
        if currAgent.population <= PARAM.F_SIZE
            nrange = ceil(PARAM.F_SPD/2 * (1 + currAgent.population/PARAM.F_SIZE));
        else
            nrange = PARAM.F_SPD;
        end
        currAgent.range = nrange;
        agent{m} = currAgent;
    end
end

% Move before hunting, using only the preceding round's information.
for p = 1:length(agent)
    if isa(agent{p},'alphaWolf')
        leader = agent{p};
        [~,agent] = migrate(leader,p,agent,leader.eaten);
        agent{p}.eaten = 0;
        agent{p}.huntTarget = [];
    end
end
for q = 1:length(agent)
    if isa(agent{q},'wolf')
        agent{q}.migration = 0;
    end
end
