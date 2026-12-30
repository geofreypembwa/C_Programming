/*
Program: Check Armstrong Number
Description: This program checks whether a number is Armstrong or not.

Concepts Used:
- loops (while)
- modulus operator (%)
- arithmetic operations
- integer power helper (no math library needed)
*/

#include <stdio.h>

// Integer power: base^exp (exp >= 0)
long long intPow(int base, int exp) {
    long long result = 1;
    for (int i = 0; i < exp; i++) {
        result *= base;
    }
    return result;
}

int main() {
    int num, original, temp, digit, count = 0;
    long long sum = 0;

    // Input number
    printf("Enter a number: ");
    if (scanf("%d", &num) != 1) {
        printf("Invalid input!\n");
        return 1;
    }

    if (num < 0) {
        printf("%d is NOT an Armstrong number\n", num);
        return 0;
    }

    original = num;
    temp = num;

    // Step 1: Count number of digits
    while (temp != 0) {
        temp = temp / 10;
        count++;
    }

    temp = num;

    // Step 2: Calculate sum of digits^count
    while (temp != 0) {
        digit = temp % 10;
        sum += intPow(digit, count);
        temp = temp / 10;
    }

    // Step 3: Check result
    if (sum == original) {
        printf("%d is an Armstrong number\n", num);
    } else {
        printf("%d is NOT an Armstrong number\n", num);
    }

    return 0;
}
