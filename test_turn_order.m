function test_turn_order()
% A fertile moose on the hunter's square must die before it can breed.
global N_IT IT_STATS ENV_DATA MESSAGES
create_control;
create_params;
for leader = 1:2
    MESSAGES = struct();
    create_environment(30);
    N_IT = 1;
    ENV_DATA.food(:) = 3;
    p = [4 4];
    a = alphaWolf(2,10,p,5,0,1,4,0);
    w = wolf(2,0,p,5,0,leader,0);
    m = moose(12,12,p,2,11);
    if leader == 1
        agent = {a,w,m};
    else
        agent = {m,a,w};
    end
    create_messages(agent);
    initialise_results(1,1,1,1);
    agnt_solve(agent);
    assert(IT_STATS.div_r(2)==0 && IT_STATS.eaten(2)==1 && IT_STATS.tot_r(2)==0);
end
end
