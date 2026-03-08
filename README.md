# Dart Fundamentals Assignment

**Name:** [Your Name]
**Student ID:** [Your ID]
**Course:** Software Engineering - Addis Ababa University
**Submission Date:** [Current Date]

## Assignment Overview
This assignment contains two Dart programs that demonstrate core programming concepts we learned in class. I built a number analyzer and an async calculator to practice lists, functions, classes, error handling, and async programming.

## Project Structure
dart-fundamentals-assignment/
│
├── task1/
│ └── number_analysis.dart # Task 1: Number analysis with min/max/sum/avg
│
├── task2/
│ └── calculator_app.dart # Task 2: Async calculator with error handling
│
├── README.md # This file - project overview
└── reflection.md # My answers to reflection questions

## Task 1: Number Analysis App

**What it does:**
This program takes a list of integers (I used 10 numbers including positives and negatives) and analyzes them using manual loops (no built-in shortcuts). It finds:
- The maximum value in the list
- The minimum value in the list  
- The sum of all numbers
- The average (as a decimal)
- Bonus: Count of negative numbers

**Sample output:**
===== NUMBER ANALYSIS APP =====
Analyzing list: [34, -7, 89, 12, -45, 67, 3, 100, -2, 55]

Maximum value: 100
Minimum value: -45
Sum of all numbers: 206
Average: 20.6
Number of negative values: 3
===== ANALYSIS COMPLETE =====

**What I learned:**
- Why starting max/min with first element is safer than 0
- How for-in loops differ from traditional for loops
- The DRY principle by reusing calculateSum in calculateAverage

## Task 2: Async Calculator App

**What it does:**
This is a calculator class that performs basic math operations (add, subtract, multiply, divide) with a twist - it simulates a 1.5 second network delay like it's fetching results from a server. It also handles errors properly when someone tries to divide by zero.

**Features:**
- Calculator class with name property
- Four arithmetic methods (add, subtract, multiply, divide)
- divide() throws ArgumentError on division by zero
- computeAsync() simulates network delay using Future.delayed
- displayResult() handles errors with try-catch
- All operations print with nice formatting

**Sample output:**
--- MyCalculator ---
add(10, 4) = 14
subtract(10, 4) = 6
multiply(10, 4) = 40
divide(10, 4) = 2.5
divide(15, 3) = 5
Error: Cannot divide by zero - math rule!
All calculations complete

**What I learned:**
- How async/await actually works (not just theory)
- Why functions should throw errors rather than handle them internally
- The importance of try-catch for preventing crashes
- How Future.delayed can simulate real-world delays

## How to Run

**For Task 1:**

cd task1
dart number_analysis.dart

For Task 2:


cd task2
dart calculator_app.dart