%% OTP Application Supervisor Tree
%% This file contains a complete OTP application with supervisor and worker

-module(otp_supervisor_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%% Internal exports for supervisor
-export([init/1]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    otp_supervisor_tree_12345_sup:start_link().

stop(_State) ->
    ok.

%% API
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor callback
init([]) ->
    %% Define child specifications
    ChildSpecs = [
        #{id => worker_1,
          start => {otp_supervisor_tree_12345_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_supervisor_tree_12345_worker]},
        #{id => worker_2,
          start => {otp_supervisor_tree_12345_worker, start_link, []},
          restart => temporary,
          shutdown => 5000,
          type => worker,
          modules => [otp_supervisor_tree_12345_worker]}
    ],
    %% Return supervisor specification
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.

%%% Separate worker module in its own file:
%%% 
%%% -module(otp_supervisor_tree_12345_worker).
%%% -behaviour(gen_server).
%%% 
%%% %% API
%%% -export([start_link/0]).
%%% 
%%% %% gen_server callbacks
%%% -export([init/1, handle_call/3, handle_cast/2, handle_info/2,
%%%          terminate/2, code_change/3]).
%%% 
%%% start_link() ->
%%%     gen_server:start_link(?MODULE, [], []).
%%% 
%%% init([]) ->
%%%     {ok, #{}}.
%%% 
%%% handle_call(_Request, _From, State) ->
%%%     {reply, ok, State}.
%%% 
%%% handle_cast(_Msg, State) ->
%%%     {noreply, State}.
%%% 
%%% handle_info(_Info, State) ->
%%%     {noreply, State}.
%%% 
%%% terminate(_Reason, _State) ->
%%%     ok.
%%% 
%%% code_change(_OldVsn, State, _Extra) ->
%%%     {ok, State}.