\l utils/aoc.q

// 2024 Day 1 — Historian Hysteria
// https://adventofcode.com/2024/day/1

lines: readLines "2024/day01/input.txt"

// parse two columns of numbers
cols: flip `int$" " vs/: lines
left:  cols 0
right: cols 1

// Part 1: sum of absolute differences between sorted lists
p1: sum abs (asc left) - asc right

// Part 2: similarity score — each left number * count of appearances in right
p2: sum left * left {sum y=x}/: right

ans[1; p1; p2]
