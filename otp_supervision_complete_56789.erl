%% Complete OTP Supervision Tree
%% This file contains all modules needed for a complete OTP application

-module(simple_app).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    simple_app_sup:start_link().

stop(_State) ->
    ok.


-module(simple_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpec = {
        simple_worker,
        {simple_worker, start_link, []},
        permanent,
        5000,
        worker,
        [simple_worker]
    },
    {ok, {{one_for_one, 5, 10}, [ChildSpec]}}.


-module(simple_worker).
-behaviour(gen_server).

-export([start_link/0, ping/0]).

-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {}).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

ping() ->
    gen_server:call(?MODULE, ping).

init([]) ->
    {ok, #state{}}.

handle_call(ping, _From, State) ->
    {reply, pong, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.