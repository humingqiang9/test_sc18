-module(otp_supervisor_tree_12345_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type, Args), {I, {I, start_link, Args}, permanent, 5000, Type, [I]}).

%% API functions
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Callback functions
init([]) ->
    %% Define child specifications
    ChildSpecs = [
        {worker_1, {otp_supervisor_tree_12345_worker, start_link, []}, 
         permanent, 5000, worker, [otp_supervisor_tree_12345_worker]},
        {worker_2, {otp_supervisor_tree_12345_worker, start_link, []}, 
         temporary, 5000, worker, [otp_supervisor_tree_12345_worker]}
    ],
    %% Return supervisor specification
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.