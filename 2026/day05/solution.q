// link: https://adventofcode.com/2026/day/5

ops: read0 `:2026/day05/input.txt;
ops: " " vs ops[0];
rawOps: {-1_1_x} each ops;  // stripped ops (no brackets) for part 2 BFS
// part 1
// possiblities for at most 3 operations
ops: enlist each ops;
pos: ops, (ops cross ops), (ops cross ops cross ops);
// only handle operaitons present in my input file
doOperation: {[c;op]
  if[op~"bksp"; s:-1_(string c); :$[s~""; 0; "J"$s]];
  if[op~"oct"; :$[c=0; 0; "J"$"c"$48+8 vs c]];
  if[op like "*->*"; nums: "->" vs op; :"J"$(ssr[string c; nums[0]; nums[1]])];
  if[op[0]="/"; x:"J"$1_op; :c div x];
  if[op[0]="*"; x:"J"$1_op; :x*c];
  if[c=0;:"J"$op];
  :"J"$(string c),op
  }

calc: {[o]
  o: $[0h=type o; o; enlist o];
  o: {-1_1_x} each o;
  0 doOperation/ o
  }
res: sum distinct {calc[x]} each pos;
// show res;

// part 2
// same as part 1 but operations that would exceed 4 digits (>9999) do nothing
doOperation: {[c;op]
  if[op~"bksp"; s:-1_(string c); :$[s~""; 0; "J"$s]];
  if[op~"oct"; r:$[c=0; 0; "J"$"c"$48+8 vs c]; $[4 < count string r; :c; :r]];
  if[op like "*->*"; nums: "->" vs op; r:"J"$(ssr[string c; nums[0]; nums[1]]); $[4 < count string r; :c; :r]];
  if[op[0]="/"; x:"J"$1_op; :c div x];
  if[op[0]="*"; x:"J"$1_op; r:x*c; $[4 < count string r; :c; :r]];
  if[c=0;:"J"$op];
  r:"J"$(string c),op;
  if[4 < count string r; :c];
  :r;
  }
// bfs: keep applying all ops to all known values until no new values appear
step: {distinct x, raze {[c] doOperation[c;] each rawOps} each x};
// manually converge
allVals: (enlist 0);
p: 0#0;
while[not allVals~p; p:allVals; allVals:step allVals];
res: sum allVals;
show res;