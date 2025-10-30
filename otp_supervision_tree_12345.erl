%% OTP Application Supervision Tree
%% This file contains a complete OTP application with supervisor and worker

-module(otp_supervision_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([init/1]).

%% API
-export([start_link/0]).

%%%===================================================================
%%% Application callbacks
%%%===================================================================

start(_StartType, _StartArgs) ->
    otp_supervision_tree_12345_sup:start_link().

stop(_State) ->
    ok.

%%%===================================================================
%%% Supervisor API
%%%===================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%%%===================================================================
%%% Supervisor callbacks
%%%===================================================================

init([]) ->
    %% Define child specifications
    WorkerSpec = {
        simple_worker,
        {simple_worker, start_link, []},
        permanent,
        5000,
        worker,
        [simple_worker]
    },
    
    %% Supervisor strategy
    SupFlags = {one_for_one, 5, 10},
    
    {ok, {SupFlags, [WorkerSpec]}}.

%%%===================================================================
%%% Internal functions
%%%===================================================================

%% Simple worker process example
-behaviour(gen_server).
-export([simple_worker_init/1, simple_worker_handle_call/3, 
         simple_worker_handle_cast/2, simple_worker_handle_info/2,
         simple_worker_terminate/2, simple_worker_code_change/3]).

-record(simple_worker_state, {}).

%% Worker API
simple_worker_start_link() ->
    gen_server:start_link({local, simple_worker}, ?MODULE, [], []).

simple_worker_init([]) ->
    {ok, #simple_worker_state{}}.

simple_worker_handle_call(ping, _From, State) ->
    {reply, pong, State};
simple_worker_handle_call(_Request, _From, State) ->
    {reply, ok, State}.

simple_worker_handle_cast(_Msg, State) ->
    {noreply, State}.

simple_worker_handle_info(_Info, State) ->
    {noreply, State}.

simple_worker_terminate(_Reason, _State) ->
    ok.

simple_worker_code_change(_OldVsn, State, _Extra) ->
    {ok, State}.