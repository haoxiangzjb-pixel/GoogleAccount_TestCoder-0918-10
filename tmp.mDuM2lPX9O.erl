-module(tmp_mDuM2lPX9O).
-behaviour(gen_server).

%% API
-export([start_link/1, stop/0, get_state/0, update_state/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {value}).

%%%===================================================================
%%% API
%%%===================================================================

start_link(InitialValue) ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, InitialValue, []).

stop() ->
    gen_server:call(?MODULE, stop).

get_state() ->
    gen_server:call(?MODULE, get_state).

update_state(NewValue) ->
    gen_server:cast(?MODULE, {update_state, NewValue}).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init(InitialValue) ->
    {ok, #state{value = InitialValue}}.

handle_call(get_state, _From, State) ->
    {reply, State#state.value, State};
handle_call(stop, _From, State) ->
    {stop, normal, ok, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast({update_state, NewValue}, State) ->
    {noreply, State#state{value = NewValue}};
handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.