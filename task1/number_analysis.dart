// Task 1: Number Analysis App
// I tried to keep this simple and it works on DartPad
// I tested with different numbers and it seems fine

// Function to find the biggest number in the list
int findMax(List<int> numbers) {
  // I start with the first number as max
  // my teacher said this is better than starting with 0
  int max = numbers[0];
  
  // Loop through each number to compare
  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] > max) {
      max = numbers[i]; // found a bigger one, update max
    }
  }
  return max;
}

// Function to find the smallest number
int findMin(List<int> numbers) {
  int min = numbers[0];
  
  // using for-in loop here just to try different style
  for (int num in numbers) {
    if (num < min) {
      min = num;
    }
  }
  return min;
}

// Function to add all numbers together
int calculateSum(List<int> numbers) {
  int total = 0;
  
  // accumulator pattern - adding each number one by one
  for (int i = 0; i < numbers.length; i++) {
    total = total + numbers[i]; // could also use += but this is clearer to me
  }
  return total;
}

// Function to calculate average
double calculateAverage(List<int> numbers) {
  // I'm calling calculateSum here like the assignment said
  int sum = calculateSum(numbers);
  
  // need to cast to double or it will do integer division
  double average = sum / numbers.length;
  return average;
}

// I added this extra function for the bonus challenge
int countNegatives(List<int> numbers) {
  int count = 0;
  for (int num in numbers) {
    if (num < 0) {
      count++;
    }
  }
  return count;
}

void main() {
  // My list of numbers - has 10 numbers including positives and negatives
  List<int> myNumbers = [34, -7, 89, 12, -45, 67, 3, 100, -2, 55];
  
  print('===== NUMBER ANALYSIS APP =====');
  print('Analyzing list: $myNumbers');
  print('--------------------------------');
  
  // Call each function and store results
  int biggest = findMax(myNumbers);
  int smallest = findMin(myNumbers);
  int totalSum = calculateSum(myNumbers);
  double avg = calculateAverage(myNumbers);
  int negativeCount = countNegatives(myNumbers); // bonus function
  
  // Print results with nice formatting
  print('Maximum value: $biggest');
  print('Minimum value: $smallest');
  print('Sum of all numbers: $totalSum');
  print('Average: $avg');
  print('Number of negative values: $negativeCount'); // bonus output
  print('===== ANALYSIS COMPLETE =====');
  
  // Q1 Answer in comments
  /*
  Q1: List<int>  could only store intergers ,were as
  list<dynamics> can store any number kind but list<int> is usefull in such a way that it prevents
  errors,like for example if we added a string by mistake ,dart catchs it early.
  */
  
  // Q2 Answer
  /*
  Q2: If I started with 0 and all numbers were negative, the max would be 0
  which isn't even in the list! Starting with first element guarantees I have
  an actual value from the list.
  */
  
  // Q3 Answer
  /*
  Q3: This demonstrates DRY (Don't Repeat Yourself) principle. By reusing
  calculateSum, I avoid writing the same loop twice and if I fix a bug in sum,
  average automatically gets the fix too.
  */
  
  // Q4 Answer
  /*
  Q4: For-in loop goes through each item directly without an index. Traditional
  for loop gives me the index number. I'd use for-in when I just need the values,
  and traditional for when I need to know the position (like modifying the list).
  */
  
  // Q5 Answer
  /*
  Q5: It crashes with RangeError. To fix it, I could add an if statement at the
  beginning checking if numbers.isEmpty, then print a message and return 0 or
  throw a clear error.
  */
}