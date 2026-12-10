
% Initialize plan
% Acts as "main" driver
plan(plan(Morning, Evening, Night)):-
    %Chunk1, Gather Employees
    get_employees(Employees),

    %Chunk2 Build empty shift list
    init_shift(morning, EmptyMorning),
    init_shift(evening, EmptyEvening),
    init_shift(night, EmptyNight),

    %Chunk3 Assign employees to valid shifts/workstations
    assign_employees(
        Employees,
        plan(EmptyMorning, EmptyEvening, EmptyNight),
        plan(Morning, Evening, Night)
    ),

    %Chunk4 Verify all stations meet minimums
    validate_shift(Morning),
    validate_shift(Evening),
    validate_shift(Night).

% Chunk 1
get_employees(Employees) :-
    findall(E, employee(E), Employees).

% Chunk 2
init_shift(Shift, ShiftSkeleton) :-
    findall(
        workstation(W, []),
        (workstation(W, _, _), \+ workstation_idle(W, Shift)),
        ShiftSkeleton
    ).

% Chunk 3
% Recursive employee assignment

% Employees all assigned
assign_employees([], Plan, Plan).

% Recursive Case
% Split list into first employee and define all else as resting
assign_employees([Emp|Rest], CurrentPlan, FinalPlan):-
    assign_one(Emp, CurrentPlan, NextPlan), %Places Emp into current plan which then produces next plan
    assign_employees(Rest, NextPlan, FinalPlan). % Recurse on rest to loop through using next plan until empty list

% Morning Shift
% First try putting Emp in morning
assign_one(Emp, plan(M, E, N), plan(NewM, E, N)) :-
    \+ avoid_shift(Emp, morning), %Fail if Emp can't work morning
    add_to_station(Emp, M, NewM).  %Insert Emp into valid station in M which produces new M

% Evening Shift
% If morning fails, try evening
assign_one(Emp, plan(M, E, N), plan(M, NewE, N)) :-
    \+ avoid_shift(Emp, evening), %Fail if Emp can't work evening
    add_to_station(Emp, E, NewE).

% Night shift
% If evening fails, try night
assign_one(Emp, plan(M, E, N), plan(M, E, NewN)) :-
    \+ avoid_shift(Emp, night), %Fail if Emp can't work night
    add_to_station(Emp, N, NewN).

% Station Placement
add_to_station(Emp, [workstation(W, Workers)|Rest], [workstation(W, [Emp|Workers])|Rest]) :-
    \+ avoid_workstation(Emp, W), % Avoids if we defined Emp can't work at the station
    workstation(W, _, Max), % Looks up max capacity of station
    length(Workers, Count), % Counts current capacity at station
    Count < Max. % Fails if station is full

% Station new try
% If end of station list reached then fail and the employee has to go to a new shift
add_to_station(Emp, [H|T], [H|NewT]) :-
    add_to_station(Emp, T, NewT). % Recurse to remaining stations


% Chunk 4
% Runs verification for conditions
validate_shift([]).
validate_shift([workstation(W, Workers)|Rest]) :-
    workstation(W, Min, _), % Lookup min capacity of workstations
    length(Workers, Count), % Count total workers assigned to a station
    Count >= Min, % If understaffed, fail and backtrack to worker assignment in chunk 3
    validate_shift(Rest). % Recurse on remaining work stations.