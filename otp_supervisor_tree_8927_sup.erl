%% Supervisor module for the OTP supervisor tree application

-module(otp_supervisor_tree_8927_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%%====================================================================
%% Supervisor callbacks
%%====================================================================

init([]) ->
    % Define child specifications for the supervision tree
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    % Example worker process
    Worker = ?CHILD(otp_supervisor_tree_8927_worker, worker),
    
    % List of child processes
    Children = [Worker],
    
    % Return the supervision tree specification
    {ok, {SupFlags, Children}}.