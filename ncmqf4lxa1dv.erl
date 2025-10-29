%% Randomly named file containing OTP supervision tree
%% This module implements the application behaviour
-module(ncmqf4lxa1dv).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    %% Start the supervision tree
    ncmqf4lxa1dv_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% Worker process module (defined within the same file for completeness)
%%====================================================================

-behaviour(gen_server).
-export([start_link/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-record(worker_state, {}).

%% Start the worker process
start_link() ->
    gen_server:start_link(?MODULE, [], []).

%% Initialize the worker state
init([]) ->
    {ok, #worker_state{}}.

%% Handle synchronous calls
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

%% Handle asynchronous messages
handle_cast(_Msg, State) ->
    {noreply, State}.

%% Handle all other messages
handle_info(_Info, State) ->
    {noreply, State}.

%% Cleanup when process terminates
terminate(_Reason, _State) ->
    ok.

%% Handle code changes
code_change(_OldVsn, State, _Extra) ->
    {ok, State}.