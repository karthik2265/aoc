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
show ans;