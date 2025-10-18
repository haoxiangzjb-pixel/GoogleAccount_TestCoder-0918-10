-module(worker_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications for this sub-supervisor
    ChildSpecs = [
        % Example worker under this supervisor
        #{id => worker_process,
          start => {worker_process, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [worker_process]}
    ],
    
    % Supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    {ok, {SupFlags, ChildSpecs}}.