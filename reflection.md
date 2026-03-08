# Reflection Questions - Dart Fundamentals Assignment

## QR1. Which concept was hardest to understand: lists and loops, classes and methods, exception handling, or async/await? Walk through the specific moment of confusion and explain how you eventually understood it.

Honestly, async/await was the hardest for me. I kept getting confused about when to use async and why my program wasn't waiting for the results. There was this one moment where I forgot to put "await" before my displayResult calls in main(), and instead of seeing the actual calculation results, I saw something like "Instance of Future" printing. I was so confused for like 20 minutes! 

I finally understood it when I thought of it like ordering food at a restaurant. When you order (call an async function), you get a receipt (Future) but not the food yet. The "await" keyword is like waiting at the counter until they call your name and give you the actual food. Without await, you're just walking around with a receipt wondering why you don't have food to eat. That analogy helped it click for me.

## QR2. Look at your Task 1 solution. If you had to change your code to analyze a list of floating-point numbers (List<double>) instead of integers, how many places in your code would need to change? What does this tell you about the importance of thinking about data types during design?

I'd need to change quite a few places actually:

1. The list declaration from List<int> to List<double>
2. The parameter types in all functions (findMax, findMin, calculateSum, calculateAverage, countNegatives)
3. Return types for findMax, findMin, calculateSum would need to change from int to double
4. The sum variable in calculateSum would need to be double
5. Probably the initial values in my loops (max and min) would need to start as numbers[0] which would now be double

That's like 10-15 places I'd have to touch. This taught me that thinking about data types at the beginning saves so much time later. If I'd planned ahead and considered that maybe we'd want decimals one day, I could have designed it more flexibly from the start.

## QR3. In Task 2, you simulated a network delay using Future.delayed(). Describe a real Flutter app feature where you would need to actually await a real asynchronous operation — not just a simulated delay. What would the Future resolve to, and what would happen to the UI while the user was waiting?

A good example would be a weather app I want to build someday. When you open the app, it needs to fetch current weather data from an API online. That's a real async operation because it depends on internet speed and server response time.

The Future would resolve to something like weather data (temperature, humidity, forecast, etc.) that comes back as JSON from the server. While waiting, the UI would show a loading spinner or maybe a shimmer effect so the user knows something is happening. If I didn't handle it async, the whole app would freeze and feel broken. That's why async is so important in real apps.

## QR4. If a colleague asked you: 'Why not just use a single function that takes the operation name as a parameter, rather than writing separate add(), subtract(), multiply(), and divide() methods?' — what would you say? Are there advantages to both approaches?

I'd say both ways can work but have different tradeoffs:

**Separate methods (what I did):**
- Easier to read and understand at a glance
- Each method does exactly one thing (cleaner design)
- If someone uses my class, they can just call .add() without remembering operation strings
- Better for autocomplete in editors

**Single function with operation parameter:**
- Less code duplication
- Easier to add new operations (just one more case in switch)
- Good if operations are generated dynamically from user input

I think for a simple calculator, separate methods make more sense because it's clearer. But if I was building something like a calculator that lets users type custom operations, the single function approach might be better. So I guess it depends on what you're building!