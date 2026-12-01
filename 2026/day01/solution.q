// link: https://adventofcode.com/2026/day/1/
\l utils/aoc.q

lines: readLines "2026/day01/input.txt";
ids: "J"$lines;
counts: count each group ids;
// part 1
mostFrequesntIds: key 3#desc counts;
res: prd mostFrequesntIds;
show res;
// part 2
mostFrequesntIds: key 3#asc counts;
res: prd mostFrequesntIds;
show res;
