-module(simple_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Add your child processes here
        % Example:
        % {child_name,
        %  {module, start_func, [args]},
        %  permanent, 5000, worker, [module]}
    ],
    RestartStrategy = {one_for_one, 5, 10},
    {ok, {RestartStrategy, ChildSpecs}}.