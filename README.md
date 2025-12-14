# enkel_markovkedja

## Description
A very short code made to solve problems for an assignment in Linear Algebra SF1681. 
The assignment was to answer some questions about a museum where the rooms are connected by korridors and each new time t = 0, 1, 2, 3... the guard will move rooms. 

If you put in this probability matrix in the code, it will answer questions like: 
- Is your matrix regular? 
- What pairs of rooms will not be connected after a set time (i.e. if you start in room A at t=0, at t=2 what rooms will you not have reached?) 
- What is the probability to reach the same room you started in after a set time? 
- What is the steady state vector (i.e if the guard continues walking around forever, what would the probability be that he at any time is in a specific room?)

## How to work the code

First create your probability matrix, the code will ask you to input it one column at a time.
- The first column represents the probability at t = 1 to end up in the different rooms if you start in room 1,
  - So if room 1 is connected to room 4 and 5 but not any other rooms, and there are 5 rooms. Input would look like this: [0,0,0,0.5,0.5].
- The second column represents the probability at t = 1 to end up in the different rooms if you start in room 2
- etc. etc. 

Code will then ask to see after whan time you want to check pairs of rooms you cannot reach.

Then time to see probability to reach the same room again.

Thats it!!

## Future
This code is not anything i plan to continue working on. It works for the one project it needed to work for. Maybe some of the code can be used for future projects though. 