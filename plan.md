## Passes

# 0-1 Parser

# 1-2 Shrink
1. Dataclasses to functions conversion
2. Shrink `and`, `or`, `is`

# 2-2 Uniquify
1. Unique param names for Lambdas

# 2-3 Reveal Functions
1. Change EVar to EFunRef when var is a function

# 3-4 Convert Assignments
1. Box free vars used in lambdas

# 4-5 Closure Conversion
1. Convert functions and lambdas to closures

# 5-5 Limist Functions
1. Put params in tuple when >8 params

# 5-6 Alloc
1. Change ETuple to code for alloc and return pointer

# 6-7 Monadic
1. Translation to atomic expressions

# 7-8 Explicate
1. Division in program blocks

# 8-9 Select
1. Translation to RISC-V with vars

# 9-10 Assign Homes
1. Translation to RISC-V with offsets instead of vars (given reg alloc)

# 10-10 Optimize

# 10-11 Patch Instructions
1. Remove offsets from source

# 11-12 Add Prelude