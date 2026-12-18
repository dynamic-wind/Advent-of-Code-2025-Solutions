# Advent of Code 2025 Solutions

My solutions for Advent of Code 2025 in Lua 5.1

## Running

The code was last tested using LuaJIT version 2.1.1795877850. It can be ran as

```bash
$ cd day01/
$ luajit part1.lua < input.txt
```

with the following exceptions:

- Part 2 of day 9 causes a stack overflow under Luajit but works fine with the
  usual Lua interpreter.

- Part 2 of day 10 depends on [SCIP](https://www.scipopt.org/) being installed.
