// link: https://adventofcode.com/2026/day/2
\l utils/aoc.q

waypoints: `$ enlist each first readLines "2026/day02/input.txt";
pm: `r`o`y`g`b`v!1 2 3 4 5 6;
ans: 0;
calcDist: {[p;c]
  np: pm[c];
  d: np-p;
  if[d <= 0; d: d + 6];
  ans:: ans + d;
  :np
  }
// part 1
// always start at red
1 calcDist/ waypoints;
show "answer for part 1 = ", string ans;
// part 2
waypointsFreq: count each group waypoints;
if[not `r in key waypointsFreq; waypointsFreq[`r]: 1];
rest: (key waypointsFreq) except `r;
order: `r, rest[idesc pm[rest]];
waypointsFreq: order!waypointsFreq[order];
waypoints: where waypointsFreq;
ans: 0;
1 calcDist/ waypoints;
show "answer for part 2 = ", string ans;