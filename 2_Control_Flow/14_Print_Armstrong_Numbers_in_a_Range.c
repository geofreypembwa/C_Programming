/*
Program: Armstrong Numbers in a Range
Description: This program prints all Armstrong numbers between
             two numbers given by the user.

Concepts Used:
- loops (for, while)
- modulus operator (%)
- functions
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

// Function to check if a number is Armstrong
int isArmstrong(int num) {
    if (num < 0)
        return 0;

    int original = num, temp = num;
    int digit, count = 0;
    long long sum = 0;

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

    // Step 3: Check if Armstrong
    return sum == original;
}

int main() {
    int start, end;

    // Input range
    printf("Enter start and end of range: ");
    if (scanf("%d %d", &start, &end) != 2) {
        printf("Invalid input!\n");
        return 1;
    }

    if (start > end) {
        printf("Invalid range! Start must be smaller than or equal to end.\n");
        return 1;
    }

    printf("Armstrong numbers between %d and %d are:\n", start, end);

    int found = 0;
    // Loop through the range
    for (int i = start; i <= end; i++) {
        if (isArmstrong(i)) {
            printf("%d ", i);
            found = 1;
        }
    }

    if (!found)
        printf("none");

    printf("\n");

    return 0;
}
