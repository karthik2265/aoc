// link: https://adventofcode.com/2026/day/5

ops: read0 `:2026/day05/input.txt;
ops: " " vs ops[0];
// part 1
// possiblities for at most 3 operations
ops: enlist each ops;
pos: ops, (ops cross ops), (ops cross ops cross ops);
// only handle operaitons present in my input file
doOperation: {[c;op]
  if[op~"bksp"; :"J"$(-1_(string c))];
  if[op~"oct"; :"J"$"c"$48+8 vs c];
  if[op like "*->*"; nums: "->" vs op; :"J"$(ssr[string c; nums[0]; nums[1]])];
  if[op[0]="*"; x:"J"$1_op; :x*c];
  if[op[0]="/"; x:"J"$1_op; :c div x];
  if[c=0;:"J"$op];
  :"J"$(string c),op
  }

calc: {[o]
  o: $[0h=type o; o; enlist o];
  o: {-1_1_x} each o;
  0 doOperation/ o
  }
res: sum distinct {calc[x]} each pos;
show res;

// part 2
c: count ops;
pos: (enlist ()) ({[curr; n] curr, {x cross ops}/[n;enlist ()]})/ (1+til c);
pos: 1_pos;
// show ops;
// show pos;
