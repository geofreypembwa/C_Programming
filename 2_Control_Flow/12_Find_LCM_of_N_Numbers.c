/*
Program: Find LCM of N Numbers
Description: This program calculates the LCM of multiple positive numbers
             entered by the user.

Concepts Used:
- arrays
- loops (for / while)
- nested LCM logic
- modulus operator (%)
*/

#include <stdio.h>

// Function to find LCM of two positive numbers
int findLCM(int a, int b) {
    int max = (a > b) ? a : b;

    while (1) {
        if (max % a == 0 && max % b == 0) {
            return max;
        }
        max++;
    }
}

int main() {
    int n;

    // Input number of elements
    printf("How many numbers do you want to enter? ");
    if (scanf("%d", &n) != 1 || n < 1) {
        printf("Invalid input! Please enter a positive count.\n");
        return 1;
    }

    int arr[n];

    // Input array elements
    printf("Enter %d numbers:\n", n);
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &arr[i]) != 1 || arr[i] < 1) {
            printf("Invalid input! All numbers must be positive integers.\n");
            return 1;
        }
    }

    // Start LCM with first element
    int lcm = arr[0];

    // Combine LCM step by step
    for (int i = 1; i < n; i++) {
        lcm = findLCM(lcm, arr[i]);
    }

    printf("LCM of given numbers is %d\n", lcm);

    return 0;
}
