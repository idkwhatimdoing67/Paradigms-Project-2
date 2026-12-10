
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
    assign_employees(Rest, NextPlan, FinalPlan) % Recurse on rest to loop through using next plan until empty list