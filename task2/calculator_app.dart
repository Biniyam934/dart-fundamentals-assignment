// Task 2: Async Calculator App
// This was tricky but I think I got it working
// The delay is noticeable - about 1.5 seconds between each result

import 'dart:async';

class Calculator {
  // Property for calculator name
  final String name;
  
  // Constructor
  Calculator(this.name);
  
  // Basic arithmetic methods
  double add(double a, double b) {
    return a + b;
  }
  
  double subtract(double a, double b) {
    return a - b;
  }
  
  double multiply(double a, double b) {
    return a * b;
  }
  
  double divide(double a, double b) {
    // Check for division by zero
    if (b == 0) {
      throw ArgumentError('Cannot divide by zero - math rule!');
    }
    return a / b;
  }
  
  // Async method that simulates network delay
  Future<double> computeAsync(double a, double b, String op) async {
    double result;
    
    // Using switch to call correct operation
    switch (op) {
      case 'add':
        result = add(a, b);
        break;
      case 'subtract':
        result = subtract(a, b);
        break;
      case 'multiply':
        result = multiply(a, b);
        break;
      case 'divide':
        result = divide(a, b);
        break;
      default:
        throw ArgumentError('Unknown operation: $op');
    }
    
    // Simulate network delay (1.5 seconds)
    // I made this a constant like the instructions said
    const delay = Duration(milliseconds: 1500);
    await Future.delayed(delay);
    
    return result;
  }
  
  // Method that handles the async call with error catching
  Future<void> displayResult(double a, double b, String op) async {
    try {
      // Wait for the async computation
      final result = await computeAsync(a, b, op);
      
      // Print formatted result
      // Using toString() to make sure decimals show properly
      print('$op($a, $b) = ${result.toString()}');
    } catch (e) {
      // Catch any errors (like division by zero)
      print('Error: $e');
    }
  }
  
  // Bonus: History feature (optional)
  List<String> history = [];
  
  void addToHistory(String record) {
    history.add(record);
  }
  
  void printHistory() {
    print('\n--- Calculation History ---');
    for (String record in history) {
      print(record);
    }
  }
}

Future<void> main() async {
  // Create calculator instance
  final myCalc = Calculator('MyCalculator');
  
  print('--- ${myCalc.name} ---');
  
  // Test all operations
  // Each call will have 1.5 second delay
  
  await myCalc.displayResult(10, 4, 'add');
  // I noticed the delay happens here - program pauses
  
  await myCalc.displayResult(10, 4, 'subtract');
  
  await myCalc.displayResult(10, 4, 'multiply');
  
  await myCalc.displayResult(10, 4, 'divide');
  
  // Extra calculation to show more examples
  await myCalc.displayResult(15, 3, 'divide');
  
  // Test error handling with division by zero
  await myCalc.displayResult(10, 0, 'divide');
  
  print('All calculations complete');
  
  // Bonus: Test history if implemented
  // myCalc.printHistory();
  
  // Q6 Answer
  /*
  Q6: Synchronous functions run immediately and block code until done.
  Async functions return a Future and don't block. divide() is sync because
  division is instant, computeAsync() is async because it simulates network delay.
  */
  
  // Q7 Answer
  /*
  Q7: Await tells Dart to pause until the Future completes. Without await,
  the program would print "Instance of Future" instead of the actual result
  because it doesn't wait for the value.
  */
  
  // Q8 Answer
  /*
  Q8: Try-catch catches the ArgumentError from divide() and prints a friendly
  message. Without it, the program would crash completely when dividing by zero.
  */
  
  // Q9 Answer
  /*
  Q9: divide() should throw an error rather than handling it because functions
  should do ONE thing well. divide() does math, error handling belongs in the
  calling code. This is called "separation of concerns."
  */
  
  // Q10 Answer
  /*
  Q10: async on main() lets me use await inside it. Yes, I could have created
  a separate async function and called it from main without making main async,
  but this way is cleaner.
  */
}