# Advent of Code — kdb+/q

Solving [Advent of Code](https://adventofcode.com) puzzles in **kdb+/q**.

## Why kdb+/q?

kdb+ is a high-performance time-series database with a terse, array-oriented query language (q). It excels at vector operations, making many AoC problems elegant one-liners. It's also a niche flex.

## Structure

```
aoc/
├── utils/
│   └── aoc.q          # shared helpers (file I/O, string parsing, etc.)
├── 2024/
│   └── day01/
│       ├── input.txt
│       └── solution.q
└── ...
```

## Running a solution

```bash
q 2024/day01/solution.q
```

Or interactively:

```bash
q
\l utils/aoc.q
\l 2024/day01/solution.q
```

## Solutions

| Year | Day | Title | Stars |
|------|-----|-------|-------|
| 2024 | 01  | Historian Hysteria | ⭐⭐ |

## Setup

Requires a [kdb+ installation](https://kx.com/kdb-personal-edition-download/) (free personal edition available).
