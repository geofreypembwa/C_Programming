/*
Program: Factorial of a Number
Description: Calculates the factorial of a number with a loop and recursion.

Concepts Used:
- functions
- recursion
- loops
*/

#include <stdio.h>

unsigned long long factorial(int n) {
    unsigned long long fact = 1;

    for (int i = 1; i <= n; i++) {
        fact = fact * i;
    }

    return fact;
}

unsigned long long Recursive_factorial(int n) {
    if (n == 0 || n == 1)
        return 1;

    return n * Recursive_factorial(n - 1);
}

int main() {
    int n;

    printf("Enter a number: ");
    if (scanf("%d", &n) != 1) {
        printf("Invalid input!\n");
        return 1;
    }

    if (n < 0) {
        printf("Factorial is not defined for negative numbers.\n");
        return 1;
    }

    if (n > 20) {
        printf("Number is too large! Use 20 or less.\n");
        return 1;
    }

    printf("Loop Factorial = %llu\n", factorial(n));
    printf("Recursive Factorial = %llu\n", Recursive_factorial(n));

    return 0;
}
