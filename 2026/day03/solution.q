// link: https://adventofcode.com/2026/day/3
\l utils/aoc.q

grid: readLines "2026/day03/input.txt";
rc: count grid;
cc: count grid[0];
treePos: raze {[r;row] r,/:where row="#"}'[til rc; grid];
// part 1
/
we start at (r,c) and try to make a square of size 2x2,3x3
and so on til we reach the end of the row. and count how 
many valid squares we were able to make.
\
checkValidSquare: {[r;c;d]
  tl: (r;c);
  bl: (r+d-1;c);
  br: (r+d-1;c+d-1);
  tr: (r;c+d-1);
  all (grid[tl[0];tl[1]] = "#"; grid[bl[0];bl[1]] = "#"; grid[br[0];br[1]] = "#"; grid[tr[0];tr[1]] = "#")
  };
calcSquaresStartingFrom: {[s;p]
  r: p[0];
  c: p[1];
  possibleSquareDimensions: 2 + til (rc-r-1);
  s + sum (checkValidSquare[r;c;] each possibleSquareDimensions)
  }
ans: 0 calcSquaresStartingFrom/ treePos;

// part 2
checkIfAllTreesAtPoints: {[tl;bl;br;tr]
  all (grid[tl[0];tl[1]] = "#"; grid[bl[0];bl[1]] = "#"; grid[br[0];br[1]] = "#"; grid[tr[0];tr[1]] = "#")
  }
findRightPoints: {[tl;bl]
  dx:bl[0] - tl[0];
  dy:bl[1] - tl[1];
  br:(bl[0] - dy;bl[1] + dx);
  tr:(tl[0] - dy;tl[1] + dx);
  (tl;bl;br;tr)
  }
calcPossibleSquaresStartingFrom: {[r;c;di]
  tl: (r;c);
  blPossibilities: (r+di) ,/: (c+1 + til (cc-c-1));
  validBlPossibilities: blPossibilities where {grid[x[0];x[1]] = "#"} each blPossibilities;
  leftPointsPossibilities: {[t;b] (t;b)}[tl;] each validBlPossibilities;
  possibleSquares: {findRightPoints[x[0];x[1]]} each leftPointsPossibilities;
  (+/) 0, {checkIfAllTreesAtPoints[x[0];x[1];x[2];x[3]]} each possibleSquares
  }
calcRotatedSquaresStartingFrom: {[s;p]
  r: p[0];
  c: p[1];
  rowOffsets: til (rc-r);
  s + sum (calcPossibleSquaresStartingFrom[r;c;] each rowOffsets),0
  }
ans: 0 calcRotatedSquaresStartingFrom/ treePos;
show ans;

