#!/usr/bin/env bash
# Build and test every C program in this repo.
# Needs only bash, gcc and standard coreutils.

set -u
cd "$(dirname "$0")" || exit 1

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

PASS_COUNT=0
FAIL_COUNT=0
ITER=0
COMPILED=1
PROG_NAME=""
CUR_FAIL=""
BIN=""

add_fail() {
    if [ -z "$CUR_FAIL" ]; then
        CUR_FAIL="$1"
    fi
}

start_prog() {
    PROG_NAME="$1"
    local src="$2"
    shift 2
    CUR_FAIL=""
    COMPILED=1
    ITER=$((ITER + 1))
    BIN="$TMPDIR/bin_$ITER"
    if ! gcc -Wall -Wextra -std=c11 "$src" -o "$BIN" "$@" >"$TMPDIR/cc.txt" 2>&1; then
        COMPILED=0
        add_fail "compile failed: $(head -n 1 "$TMPDIR/cc.txt")"
    elif [ -s "$TMPDIR/cc.txt" ]; then
        COMPILED=0
        add_fail "compiler warning: $(head -n 1 "$TMPDIR/cc.txt")"
    fi
}

run_ok() {
    [ "$COMPILED" = 1 ] || return 0
    local input="$1"
    shift
    printf '%s' "$input" >"$TMPDIR/input.txt"
    timeout 5 "$BIN" <"$TMPDIR/input.txt" >"$TMPDIR/out.txt" 2>&1
    local rc=$?
    if [ "$rc" -ne 0 ]; then
        add_fail "expected exit 0, got $rc"
    fi
    local want
    for want in "$@"; do
        if ! grep -Fq -- "$want" "$TMPDIR/out.txt"; then
            add_fail "missing output: $want"
        fi
    done
}

run_fail() {
    [ "$COMPILED" = 1 ] || return 0
    local input="$1"
    shift
    printf '%s' "$input" >"$TMPDIR/input.txt"
    timeout 5 "$BIN" <"$TMPDIR/input.txt" >"$TMPDIR/out.txt" 2>&1
    local rc=$?
    if [ "$rc" -eq 0 ]; then
        add_fail "expected non-zero exit, got 0"
    fi
    local want
    for want in "$@"; do
        if ! grep -Fq -- "$want" "$TMPDIR/out.txt"; then
            add_fail "missing output: $want"
        fi
    done
}

end_prog() {
    if [ -z "$CUR_FAIL" ]; then
        echo "PASS $PROG_NAME"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        echo "FAIL $PROG_NAME: $CUR_FAIL"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
}

# ---------- 1_Basics ----------
start_prog "1_Basics/01_Hello.c" "1_Basics/01_Hello.c"
run_ok "" "Hello World"
end_prog

start_prog "1_Basics/02_Print_my_name.c" "1_Basics/02_Print_my_name.c"
run_ok $'Alice\n' "Your Name: Alice"
end_prog

start_prog "1_Basics/03_Printing_integers_btn_two_numbers.c" "1_Basics/03_Printing_integers_btn_two_numbers.c"
run_ok $'1 5\n' "2, 3, 4, 5,"
end_prog

start_prog "1_Basics/04_Adding_two_numbers.c" "1_Basics/04_Adding_two_numbers.c"
run_ok $'12 30\n' "Using + : 42" "Using ++/-- : 42" "Using bitwise : 42"
end_prog

start_prog "1_Basics/05_Check_whether_a_number_is_prime.c" "1_Basics/05_Check_whether_a_number_is_prime.c"
run_ok $'7\n' "7 is a prime number."
run_ok $'8\n' "8 is not a prime number."
end_prog

start_prog "1_Basics/06_Multiply_two_numbers.c" "1_Basics/06_Multiply_two_numbers.c"
run_ok $'2.5 4\n' "Product: 10.00"
end_prog

start_prog "1_Basics/07_Print_the_ASCII_Value_of_a_Character.c" "1_Basics/07_Print_the_ASCII_Value_of_a_Character.c"
run_ok "A" "The ASCII value of 'A' is 65"
end_prog

start_prog "1_Basics/08_Swap_Two_Numbers.c" "1_Basics/08_Swap_Two_Numbers.c"
run_ok $'3 5\n' "Using temporary variable:" "Using arithmetic operations:" "Using XOR operator:" "a = 5, b = 3"
end_prog

start_prog "1_Basics/09_Convert_Temperature_between_Fahrenheit_and_Celsius.c" "1_Basics/09_Convert_Temperature_between_Fahrenheit_and_Celsius.c"
run_ok $'1\n212\n' "Temperature in Celsius: 100.00"
run_ok $'2\n100\n' "Temperature in Fahrenheit: 212.00"
end_prog

start_prog "1_Basics/10_Find_Size_of_Data_Types.c" "1_Basics/10_Find_Size_of_Data_Types.c"
run_ok "" "Size of char: 1 bytes" "Size of int: 4 bytes" "Size of double: 8 bytes"
end_prog

start_prog "1_Basics/11_Add_Two_Complex_Numbers.c" "1_Basics/11_Add_Two_Complex_Numbers.c"
run_ok $'1 2\n3 4\n' "Sum = 4.00 + 6.00i"
end_prog

start_prog "1_Basics/12_Print_Prime_Numbers_Between_Two_Numbers.c" "1_Basics/12_Print_Prime_Numbers_Between_Two_Numbers.c"
run_ok $'10\n20\n' "Prime numbers between 10 and 20 are:" "11 13 17 19"
end_prog

start_prog "1_Basics/13_Calculate_Simple_Interest.c" "1_Basics/13_Calculate_Simple_Interest.c"
run_ok $'1000 5 2\n' "Simple Interest = 100.00"
end_prog

start_prog "1_Basics/14_Calculate_Compound_Interest.c" "1_Basics/14_Calculate_Compound_Interest.c"
run_ok $'1000 10 2 1\n' "Compound Interest = 210.00" "Total Amount = 1210.00"
end_prog

start_prog "1_Basics/15_Calculate_Area_and_Perimeter.c" "1_Basics/15_Calculate_Area_and_Perimeter.c"
run_ok $'1\n4 5\n' "Area = 20.00" "Perimeter = 18.00"
end_prog

# ---------- 2_Control_Flow ----------
start_prog "2_Control_Flow/01_Check_Whether_a_Number_is_+ve_,_-ve_or_zero.c" "2_Control_Flow/01_Check_Whether_a_Number_is_+ve_,_-ve_or_zero.c"
run_ok $'-5\n' "If-Else Method: Negative" "Bitwise Method: Negative"
run_ok $'0\n' "If-Else Method: Zero" "Bitwise Method: Zero"
end_prog

start_prog "2_Control_Flow/03_Check_Vowel_or_Consonant.c" "2_Control_Flow/03_Check_Vowel_or_Consonant.c"
run_ok $'a\n' "a is a Vowel" "--- Method 2: Using strchr() ---"
run_ok $'b\n' "b is a Consonant"
end_prog

start_prog "2_Control_Flow/04_Find_Largest_Number.c" "2_Control_Flow/04_Find_Largest_Number.c"
run_ok $'3\n10 25 7\n' "The largest number is: 25"
run_fail $'0\n' "Invalid input. Please enter a positive number."
end_prog

start_prog "2_Control_Flow/05_Sum_of_Natural_Numbers.c" "2_Control_Flow/05_Sum_of_Natural_Numbers.c"
run_ok $'5\n' "Sum using while loop = 15" "Sum using for loop = 15" "Sum using recursion = 15" "Sum using function = 15" "Sum using formula = 15"
run_fail $'-5\n' "Invalid input! Please enter a positive integer."
end_prog

start_prog "2_Control_Flow/06_Print_Alphabets.c" "2_Control_Flow/06_Print_Alphabets.c"
run_ok "" "Alphabets using ASCII values:" "A B C D" "a b c d" "Alphabets using character variable (for loop):"
end_prog

start_prog "2_Control_Flow/07_Check_Leap_Year.c" "2_Control_Flow/07_Check_Leap_Year.c"
run_ok $'2024\n' "2024 is a Leap Year."
run_ok $'1900\n' "1900 is NOT a Leap Year."
end_prog

start_prog "2_Control_Flow/08_Factorial_of_a_Number.c" "2_Control_Flow/08_Factorial_of_a_Number.c"
run_ok $'5\n' "Factorial using loop = 120" "Factorial using recursion = 120"
run_ok $'0\n' "Factorial using loop = 1" "Factorial using recursion = 1"
run_fail $'-5\n' "Factorial is not defined for negative numbers."
run_fail $'21\n' "Number is too large! Use 20 or less."
end_prog

start_prog "2_Control_Flow/09_Simple_Calculator.c" "2_Control_Flow/09_Simple_Calculator.c"
run_ok $'+\n12 8\n' "Result = 20.00"
run_ok $'*\n6 7\n' "Result = 42.00"
run_fail $'/\n8 0\n' "Error: Division by zero is not allowed."
end_prog

start_prog "2_Control_Flow/10_Multiplication_Table.c" "2_Control_Flow/10_Multiplication_Table.c"
run_ok $'3\n4\n' "Multiplication Table of 3:" "3 * 1 = 3" "3 * 4 = 12"
end_prog

start_prog "2_Control_Flow/11_Print_Fibonacci_Series.c" "2_Control_Flow/11_Print_Fibonacci_Series.c"
run_ok $'6\n' "Fibonacci Series:" "0 1 1 2 3 5"
run_ok $'0\n' "Invalid number of terms"
end_prog

start_prog "2_Control_Flow/12_Find_LCM_of_N_Numbers.c" "2_Control_Flow/12_Find_LCM_of_N_Numbers.c"
run_ok $'3\n4 6 8\n' "LCM of given numbers is 24"
run_fail $'3\n4 6 -8\n' "Invalid input! All numbers must be positive integers."
run_fail $'-1\n' "Invalid input! Please enter a positive count."
end_prog

start_prog "2_Control_Flow/13_Check_Armstrong_Number.c" "2_Control_Flow/13_Check_Armstrong_Number.c"
run_ok $'153\n' "153 is an Armstrong number"
run_ok $'123\n' "123 is NOT an Armstrong number"
run_ok $'-5\n' "-5 is NOT an Armstrong number"
end_prog

start_prog "2_Control_Flow/14_Print_Armstrong_Numbers_in_a_Range.c" "2_Control_Flow/14_Print_Armstrong_Numbers_in_a_Range.c"
run_ok $'10 20\n' "Armstrong numbers between 10 and 20 are:" "none"
run_ok $'100 200\n' "Armstrong numbers between 100 and 200 are:" "153"
run_fail $'50 10\n' "Invalid range! Start must be smaller than or equal to end."
end_prog

start_prog "2_Control_Flow/15_Reverse_a_Number.c" "2_Control_Flow/15_Reverse_a_Number.c"
run_ok $'123\n' "Reversed number = 321"
run_ok $'-123\n' "Reversed number = -321"
end_prog

start_prog "2_Control_Flow/16_Check_Palindrome_Number.c" "2_Control_Flow/16_Check_Palindrome_Number.c"
run_ok $'121\n' "121 is a Palindrome number"
run_ok $'123\n' "123 is NOT a Palindrome number"
run_ok $'-121\n' "-121 is NOT a Palindrome number"
end_prog

start_prog "2_Control_Flow/17_Check_Neon_Number.c" "2_Control_Flow/17_Check_Neon_Number.c"
run_ok $'9\n' "9 is a Neon number"
run_ok $'10\n' "10 is NOT a Neon number"
end_prog

start_prog "2_Control_Flow/18_Print_Factors_of_a_Number.c" "2_Control_Flow/18_Print_Factors_of_a_Number.c"
run_ok $'12\n' "Divisors of 12 are: 1 2 3 4 6 12"
end_prog

start_prog "2_Control_Flow/19_Even_Index_Fibonacci_Sum.c" "2_Control_Flow/19_Even_Index_Fibonacci_Sum.c"
run_ok $'5\n' "Sum of Fibonacci numbers at even indexes = 88"
end_prog

# ---------- 3_Pattern_Printing ----------
start_prog "3_Pattern_Printing/1_Menu_Driven_Pattern_Generator.c" "3_Pattern_Printing/1_Menu_Driven_Pattern_Generator.c"
run_ok $'3\n1\n0\n' "Enter number of rows:" "* * *" "Exiting..."
run_fail $'0\n' "Invalid input! Please enter a positive number of rows."
run_ok $'3\nx\n' "Invalid input! Exiting..."
end_prog

start_prog "3_Pattern_Printing/2_Pascal's_Triangle.c" "3_Pattern_Printing/2_Pascal's_Triangle.c"
run_ok $'4\n' "1 2 1" "1 3 3 1"
end_prog

start_prog "3_Pattern_Printing/3_Floyd's_Triangle.c" "3_Pattern_Printing/3_Floyd's_Triangle.c"
run_ok $'3\n' "1" "2 3" "4 5 6"
end_prog

start_prog "3_Pattern_Printing/4_Reversed_Floyd's_Triangle.c" "3_Pattern_Printing/4_Reversed_Floyd's_Triangle.c"
run_ok $'3\n' "6 5 4" "3 2" "F E D" "C B"
end_prog

# ---------- 4_Functions ----------
start_prog "4_Functions/01_Check_Prime_Number_Using_Function.c" "4_Functions/01_Check_Prime_Number_Using_Function.c"
run_ok $'17\n' "17 is a Prime number"
run_ok $'15\n' "15 is NOT a Prime number"
end_prog

start_prog "4_Functions/02_Prime_Numbers_Between_Two_Intervals.c" "4_Functions/02_Prime_Numbers_Between_Two_Intervals.c"
run_ok $'10\n30\n' "Prime numbers between 10 and 30 are:" "11 13 17 19 23 29"
end_prog

start_prog "4_Functions/03_Finds_Roots_of_Quadratic_Equation.c" "4_Functions/03_Finds_Roots_of_Quadratic_Equation.c" -lm
run_ok $'1 -3 2\n' "Roots are real and different" "Root1 = 2.00" "Root2 = 1.00"
run_ok $'1 2 1\n' "Roots are real and same" "Root = -1.00"
end_prog

start_prog "4_Functions/04_Number_as_Sum_of_Two_Prime_Numbers.c" "4_Functions/04_Number_as_Sum_of_Two_Prime_Numbers.c"
run_ok $'34\n' "Yes, 34 = 3 + 31"
run_ok $'11\n' "No, cannot be expressed as sum of two primes"
end_prog

start_prog "4_Functions/05_Sum_of_Natural_Number.c" "4_Functions/05_Sum_of_Natural_Number.c"
run_ok $'5\n' "Sum = 15"
end_prog

start_prog "4_Functions/06_Calculate_Factorial.c" "4_Functions/06_Calculate_Factorial.c"
run_ok $'5\n' "Loop Factorial = 120" "Recursive Factorial = 120"
run_fail $'-3\n' "Factorial is not defined for negative numbers."
run_fail $'21\n' "Number is too large! Use 20 or less."
run_fail $'abc\n' "Invalid input!"
end_prog

start_prog "4_Functions/07_HCF_of_Numbers.c" "4_Functions/07_HCF_of_Numbers.c"
run_ok $'12 18\n4\n' "Brute Force     : 6" "Recursive EUCLID: 6" "Iterative EUCLID: 6"
run_ok $'12 18\n1\n' "GCD (Brute Force) = 6"
end_prog

# ---------- 12_Small_Projects ----------
start_prog "12_Small_Projects/01_Student_Grade_Average.c" "12_Small_Projects/01_Student_Grade_Average.c"
run_ok $'3\n80\n90\n70\n' "Maximum: 90.00" "Minimum: 70.00" "Average: 80.00" "Grade: B" "Pass"
run_fail $'-1\n' "Invalid input!"
run_fail $'3\n80\n150\n70\n' "Invalid grade!"
end_prog

echo
echo "$PASS_COUNT passed, $FAIL_COUNT failed"
[ "$FAIL_COUNT" -eq 0 ]
