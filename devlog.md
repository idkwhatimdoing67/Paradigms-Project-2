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