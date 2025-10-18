%% OTP Application Supervision Tree
%% This file demonstrates a complete OTP application structure with:
%% - Application behavior
%% - Supervisor behavior
%% - Gen_server worker process

-module(random_app_tree).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%% Internal supervisor
-behaviour(supervisor).
-export([init/1]).

%% Start the application
start(_StartType, _StartArgs) ->
    start_link().

%% Start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor initialization
init([]) ->
    % Define child specifications
    WorkerSpec = {
        worker,                                     % ID
        {random_worker, start_link, []},           % Start function
        permanent,                                  % Restart strategy
        5000,                                       % Shutdown time
        worker,                                     % Type
        [random_worker]                             % Modules used
    },
    
    % Create child processes list
    Children = [WorkerSpec],
    
    % Define supervisor strategy
    SupFlags = {
        one_for_one,                                % Restart strategy
        5,                                          % Max restarts
        10                                          % Time period
    },
    
    % Return supervisor specification
    {ok, {SupFlags, Children}}.

%% Stop the application
stop(_State) ->
    ok.

%% Internal worker module implementation
-module(random_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {name = "random_worker"}).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    io:format("Random worker started~n"),
    {ok, #state{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    io:format("Random worker terminated~n"),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.