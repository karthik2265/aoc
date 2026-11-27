// Advent of Code — shared utilities

// read puzzle input as list of strings (one per line)
readLines:{read0 hsym`$x}

// read input as a single string
readRaw:{raze read0 hsym`$x}

// split string on delimiter
split:{[delim;s] delim vs s}

// parse list of integers from a file (one per line)
readInts:{`int$readLines x}

// parse 2D grid from file (list of char lists)
readGrid:{readLines x}
