% Employees
employee(alice).
employee(bob).
employee(charlie).
employee(diana).

% Workstations: workstation(Name, Min, Max)
workstation(register, 1, 2).
workstation(kitchen, 1, 2).

% Idle workstations: workstation_idle(Staion, shift)
workstation_idle(register, evening).
workstation_idle(kitchen, night).

% Workstation avoidances: avoid workstation(Employee, Station)
avoid_workstation(alice, kitchen).

%Shift avoidances: avoid_shift(Employee, Shift)
avoid_shift(bob, night).
avoid_shift(charlie, morning).