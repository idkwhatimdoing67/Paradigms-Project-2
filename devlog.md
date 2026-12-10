6:10PM
Getting prolog setup on VSCode.  Will likely work with a test file to ensure that all works properly.  Been working a bit on a plan pre-setup so hopefully implementation will go smoothly.

6:17PM
Thankfully prolog itself works well after an initial test so I can move on with implementation.

I plan on structuring this with 2 files (plus the testing.pl provided).

facts.pl will supply the domain facts so discussing employee/1, workstation_idle/2, avoid_workstation/2 and avoid_shift/2 will be looped into it.

plan.pl will be the core solver and implement plan/1

Right now I'm going to just get the facts setup before diving into the core program.

6:30
Wrote in the facts for facts.pl we now have the setup there plus a test to ensure it compiled.

Now that this is written in I'm planning to follow a chunk setup for plan.pl to ideally get a clean write in

Chunk1:
We get employees gathered along with active stations for the shift

Chunk2:
Build empty shift lists so we know to exclude them

Chunk3:
Recurse thru employee list, the idea is to place each into a valid shift and workstation while enforcing the shift avoidance and workstation avoidance.

Chunk4:
We check to ensure all the rules are valid.

So one more time conceptually its just gather, identify where not to place, place into valid shifts/stations avoid bad ones, check to make sure we follow our own rules.

6:45PM
I've now written up the sort of "main" driver of the code.  The goal being to keep this as familiar/OOP as possible (sort of) where I wrote up the chunk where the code will move through these defined chunks and now I just need to writeup the logic for each specific chunk after I solidify the skelaton.

6:53PM
I misspell skeleton apparently

Also I've finished up the first two chunks but going to test I have an "illegal start of term" error. 

7:00PM
Looks like it was an extra comma in Chunk2, I ran a small test to check if the lists were properly made with this check.

Input:
12 ?- init_shift(morning, M), init_shift(evening, E), init_shift(night, N).

Output:
M = [workstation(register, []), workstation(kitchen, [])],
E = [workstation(kitchen, [])],
N = [workstation(register, [])].

With this it looks like Chunk1/2 are properly written and I'm going to start moving to Chunk 3.

Chunk 3:
I imagine will be the most complicated logic.  This is recursively assigning employees to shifts.

7:10PM
Employee assignment recursion
Base: All employees assigned.
Recursion: Start at top of list of employees, we assign them to CurrentPlan which then produces nextplan, call itself with rest and nextplan to continue loop.  All breaks when no employees left to be assigned.

Now that this is done (fingers crossed) I need to elaborate where the assigned employees go.

7:20 PM
The shift blocks should be ready, I worked on the morning assignment and pasted with some adjustments that code over to evening and night.

With the shift times settled, just need logic for the station.

I'm thinking the logic will follow the idea of the shift times where we just try to place the people at the first available station and then check for compliance/move them if they can't.


7:31
Added that and then one more piece to recurse through the station list if the first placement fails.  The idea is that if they go through the list without a station then they fail the shift and need to be assigned a new one from the earlier logic.

Currently testing and ran into some bugs. Current test for chunk 3:
19 ?- add_to_station(alice, [workstation(register, []), workstation(kitchen, [])], NewM).
ERROR: Unknown procedure: add_to_station/3 (DWIM could not correct goal)

7:36 PM
Had to go throw some periods in and remember to reload my files in the terminal before trying out my test run.
Chunk 3 had a successful test

Input:
add_to_station(alice, [workstation(register, []), workstation(kitchen, [])], NewM).

Output
NewM = [workstation(register, [alice]), workstation(kitchen, [])] 

Moving to Chunk 4

7:43 PM
I've now written the verification section which is chunk 4.  Will now begin testing.


7:45 PM
Testing looks good.

26 ?- plan(P).
P = plan([workstation(register, [alice]), workstation(kitchen, [bob])], [workstation(kitchen, [charlie])], [workstation(register, [diana])]) .

27 ?- plan(P), no_work(P, Person).
false.

28 ?- plan(P), double_work(P, Person).
false.


8:00 PM
Additional Testing successful

33 ?- once(plan(P)), works_at(P, _, Emp, Station), avoid_workstation(Emp, Station).
false.

34 ?- once(plan(P)), works_at(P, Shift, Emp, _), avoid_shift(Emp, Shift).
false.

35 ?- once(plan(P)), works_at(P, Shift, _, Station), workstation_idle(Station, Shift).
false.

