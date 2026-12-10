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