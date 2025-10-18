-module(simple_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker process - a gen_server
        #{id => example_server,
          start => {example_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_server]},
        
        % Example worker process - another gen_server
        #{id => data_processor,
          start => {data_processor, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [data_processor]},
        
        % Example supervisor child (if you need a subtree)
        #{id => worker_sup,
          start => {worker_sup, start_link, []},
          restart => permanent,
          shutdown => infinity,
          type => supervisor,
          modules => [worker_sup]}
    ],
    
    % Supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    {ok, {SupFlags, ChildSpecs}}.