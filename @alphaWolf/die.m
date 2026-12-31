function [agt,klld,agent]=die(agt,cn,agent)
global PARAM IT_STATS N_IT MESSAGES
% Ordinary wolves act first in reverse index order. Count only survivors.
members = find(MESSAGES.atype(:)==3 & ~MESSAGES.dead(:));
members = members(cellfun(@(w) w.packNo==cn,agent(members)));
agt.age = agt.age+1;
klld = 0;
deaths = 0;
if agt.food <= PARAM.F_MINFOOD*(numel(members)+1)
    if isempty(members)
        MESSAGES.dead(cn)=1;
        klld=1;
    else
        MESSAGES.dead(members(1))=1;
        members(1)=[];
    end
    deaths=1;
end
if ~klld && agt.age>=PARAM.F_MAXAGE
    if isempty(members)
        MESSAGES.dead(cn)=1;
        klld=1;
    else
        % The successor has already aged this round. Reuse the leader slot.
        agt.age=agent{members(end)}.age;
        MESSAGES.dead(members(end))=1;
        members(end)=[];
    end
    deaths=deaths+1;
end
agt.population=numel(members);
IT_STATS.died_f(N_IT+1)=IT_STATS.died_f(N_IT+1)+deaths;
end
