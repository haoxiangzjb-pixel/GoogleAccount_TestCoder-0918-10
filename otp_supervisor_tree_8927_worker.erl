%% Worker process for the OTP supervisor tree application

-module(otp_supervisor_tree_8927_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, echo/1, counter/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-record(state, {counter = 0}).

%%====================================================================
%% API
%%====================================================================

start_link() ->
    gen_server:start_link(?MODULE, [], []).

echo(Message) ->
    gen_server:call(?MODULE, {echo, Message}).

counter() ->
    gen_server:call(?MODULE, get_counter).

%%====================================================================
%% Gen Server callbacks
%%====================================================================

init([]) ->
    {ok, #state{}}.

handle_call({echo, Message}, _From, State) ->
    {reply, Message, State};
    
handle_call(get_counter, _From, State = #state{counter = Counter}) ->
    {reply, Counter, State#state{counter = Counter + 1}}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.