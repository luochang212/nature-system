function [agt,new]=breed(agt,cn)
global PARAM IT_STATS N_IT
new={};
fraction=1/2;
if agt.population>PARAM.F_SIZE
    fraction=1/4;
end
litter=ceil(agt.population*fraction);
remaining=ceil(agt.food*(1-fraction));
% Reserve for the leader, surviving hunters and the entire proposed litter.
reserve=PARAM.RESERVE_ROUNDS*(1+agt.population+litter);
if litter>0 && agt.last_breed>=PARAM.F_BRDFQ && ...
        agt.food>=PARAM.F_FOODBRD*agt.population && remaining>=reserve
    for f=1:litter
        new{f}=wolf(0,0,agt.pos,PARAM.F_SPD,0,cn,0);
    end
    agt.food=remaining;
    agt.last_breed=0;
    IT_STATS.div_f(N_IT+1)=IT_STATS.div_f(N_IT+1)+litter;
else
    agt.last_breed=agt.last_breed+1;
end
end
