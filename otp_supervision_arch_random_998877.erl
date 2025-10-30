%% OTP Supervision Tree Architecture
%% This file documents the complete OTP supervision tree structure
%% comprising three modules that work together to form a complete application

%% ============================================================================
%% 1. APPLICATION MODULE
%% ============================================================================

%% The application module implements the application behavior and is the entry
%% point for the OTP application. It starts the top-level supervisor.
-module(otp_supervision_arch_random_998877_app).
-behaviour(application).

%% API
-export([start/2, stop/1]).

%% Application callback implementation
start(_StartType, _StartArgs) ->
    %% Start the main supervisor
    otp_supervision_arch_random_998877_sup:start_link().

stop(_State) ->
    %% Perform any necessary cleanup when application stops
    ok.


%% ============================================================================
%% 2. SUPERVISOR MODULE
%% ============================================================================

%% The supervisor module implements the supervisor behavior and manages child
%% processes according to the OTP supervision principles.
-module(otp_supervision_arch_random_998877_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Start the supervisor process
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Initialize the supervisor with child specifications
init([]) ->
    %% Define the child processes to be supervised
    ChildSpecs = [
        %% Example worker process
        {
            otp_supervision_arch_random_998877_worker,
            {otp_supervision_arch_random_998877_worker, start_link, []},
            permanent,    % Restart strategy: permanent, temporary, or transient
            5000,         % Shutdown time
            worker,       % Process type: worker or supervisor
            [otp_supervision_arch_random_998877_worker]  % Modules
        }
    ],
    
    %% Define the supervision strategy
    SupFlags = {
        one_for_one,    % Restart strategy: one_for_one, one_for_all, rest_for_one, or simple_one_for_one
        5,              % Max restarts within time period
        10              % Time period in seconds
    },
    
    %% Return the supervisor specification
    {ok, {SupFlags, ChildSpecs}}.


%% ============================================================================
%% 3. WORKER PROCESS MODULE
%% ============================================================================

%% A sample worker process implementing the gen_server behavior.
%% This process would contain the actual business logic of the application.
-module(otp_supervision_arch_random_998877_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, ping/0]).

%% Gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% Record to hold the state of the worker process
-record(state, {
    counter = 0
}).

%% Start the worker process
start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

%% Example API call to ping the server
ping() ->
    gen_server:call(?MODULE, ping).

%% Initialize the gen_server state
init([]) ->
    {ok, #state{}}.

%% Handle synchronous calls
handle_call(ping, _From, State) ->
    {reply, pong, State};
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


%% ============================================================================
%% 4. OTP APPLICATION STRUCTURE OVERVIEW
%% ============================================================================

%% The OTP supervision tree follows this hierarchy:
%% 
%% Application (otp_supervision_arch_random_998877_app)
%%   └── Supervisor (otp_supervision_arch_random_998877_sup)
%%       └── Worker Processes (otp_supervision_arch_random_998877_worker)
%% 
%% This structure provides:
%% - Fault tolerance through supervision
%% - Process isolation
%% - Clean startup and shutdown procedures
%% - Code upgrade capabilities
%% - Standardized application structure