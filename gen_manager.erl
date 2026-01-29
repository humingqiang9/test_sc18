-module(gen_manager).
-behaviour(gen_server).

%% API
-export([start_link/1,
         get_state/1,
         set_state/2,
         update_state/2]).

%% gen_server callbacks
-export([init/1,
         handle_call/3,
         handle_cast/2,
         handle_info/2,
         terminate/2,
         code_change/3]).

-record(state, {
    data = #{} :: map()
}).

%%====================================================================
%% API
%%====================================================================

start_link(InitialState) ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, InitialState, []).

get_state(Pid) ->
    gen_server:call(Pid, get_state).

set_state(Pid, NewState) ->
    gen_server:cast(Pid, {set_state, NewState}).

update_state(Pid, UpdateFun) ->
    gen_server:cast(Pid, {update_state, UpdateFun}).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init(InitialState) ->
    State = #state{data = InitialState},
    {ok, State}.

handle_call(get_state, _From, State) ->
    {reply, State#state.data, State};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast({set_state, NewState}, _State) ->
    NewStateRecord = #state{data = NewState},
    {noreply, NewStateRecord};

handle_cast({update_state, UpdateFun}, State) when is_function(UpdateFun, 1) ->
    UpdatedData = UpdateFun(State#state.data),
    NewStateRecord = State#state{data = UpdatedData},
    {noreply, NewStateRecord};

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
