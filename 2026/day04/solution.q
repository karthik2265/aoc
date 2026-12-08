// link: https://adventofcode.com/2026/day/4

f:{[x;m]
    p: where x<>"?";
    v: x p;
    validPeriod:{[v;p;y] all 2>count each distinct each v group p mod y};
    1 + first where validPeriod[v;p;] each 1+til m
    }

i: read0 `:2026/day04/input.txt;
lengths: count each i;
costs: f'[i; lengths];
show sum costs;

i: raze i;
show f[i;count i];
