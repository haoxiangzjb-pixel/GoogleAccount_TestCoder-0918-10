%% OTP Supervision Tree Example
%% This module demonstrates the structure of a complete OTP application
%% with application, supervisor, and worker modules.

-module(otp_supervision_example_abc123).
-export([start_app/0, stop_app/0, start_worker/0, ping_worker/0]).

%% Function to demonstrate starting the application
start_app() ->
    application:start(otp_supervision_example_abc123).

%% Function to demonstrate stopping the application
stop_app() ->
    application:stop(otp_supervision_example_abc123).

%% Function to start a worker process directly
start_worker() ->
    simple_worker:start_link().

%% Function to ping the worker process
ping_worker() ->
    simple_worker:ping().

%% This would normally be in a separate .app file
%% Application resource file contents:
%% {application, otp_supervision_example_abc123,
%%  [{description, "OTP Supervision Tree Example"},
%%   {vsn, "1.0.0"},
%%   {registered, []},
%%   {applications, [kernel, stdlib]},
%%   {mod, {otp_supervision_example_abc123, []}},
%%   {env, []}
%%  ]}.