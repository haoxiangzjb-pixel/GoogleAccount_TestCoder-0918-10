%% OTP Application Supervisor Tree
%% This module demonstrates a complete OTP application structure with supervisor and worker processes

-module(otp_supervisor_tree_8927).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/0, get_worker_pid/0]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    % Start the top-level supervisor
    otp_supervisor_tree_8927_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% API functions
%%====================================================================

start_worker() ->
    supervisor:start_child(otp_supervisor_tree_8927_sup, []).

get_worker_pid() ->
    case whereis(otp_supervisor_tree_8927_sup) of
        undefined -> 
            {error, supervisor_not_found};
        SupPid -> 
            case supervisor:which_children(SupPid) of
                [] -> 
                    {error, no_children};
                [{_Id, Pid, _Type, _Modules}|_] -> 
                    {ok, Pid}
            end
    end.