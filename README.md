# C_Programming

My C programming practice, from the basics to small projects. Each `.c` file is a standalone program.

## Folders

- `1_Basics/` — input/output, arithmetic, temperature conversion, simple and compound interest, area and perimeter, complex numbers
- `2_Control_Flow/` — conditions, loops, primes, factorial, LCM, Fibonacci, Armstrong numbers, palindrome, neon number, factors
- `3_Pattern_Printing/` — menu-driven pattern generator, Pascal's triangle, Floyd's triangle, reversed Floyd's triangle
- `4_Functions/` — prime checks, quadratic roots, sum of primes, factorial, HCF (GCD) with three methods
- `12_Small_Projects/` — student grade average

## How to compile and run

Use GCC with warnings on:

```bash
gcc -Wall -Wextra 2_Control_Flow/13_Check_Armstrong_Number.c -o app
./app
```

One file needs the math library: `4_Functions/03_Finds_Roots_of_Quadratic_Equation.c` uses `sqrt()`. Add `-lm` for it:

```bash
gcc -Wall -Wextra 4_Functions/03_Finds_Roots_of_Quadratic_Equation.c -o app -lm
./app
```

All files compile with GCC 16 without warnings.

## Notes

- Programs check their input. Bad input prints a message instead of crashing.
- Factorial programs accept numbers up to 20 only (`20!` is the largest factorial that fits in 64 bits).
