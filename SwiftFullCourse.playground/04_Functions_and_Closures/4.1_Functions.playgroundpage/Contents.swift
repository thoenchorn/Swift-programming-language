//: # 4.1 Functions
//: ## Basic Function
//: Simple function without parameters

func sayHello() {
    print("Hello, World!")
}

sayHello()

//: ## Function with Parameters
//: Function that takes parameters

func greet(name: String) {
    print("Hello, \(name)!")
}

greet(name: "Sokha")
greet(name: "Sophea")

//: ## Function with Return Value
//: Function that returns a value

func add(a: Int, b: Int) -> Int {
    return a + b
}

let sum = add(a: 5, b: 3)
print("Sum: \(sum)")

//: ## Function with Multiple Parameters
//: Function with multiple parameters

func calculateArea(length: Double, width: Double) -> Double {
    return length * width
}

let area = calculateArea(length: 10.0, width: 5.0)
print("Area: \(area)")

//: ## Function with Default Parameters
//: Function with default parameter values

func greetWithDefault(name: String, greeting: String = "Hello") {
    print("\(greeting), \(name)!")
}

greetWithDefault(name: "Sokha")
greetWithDefault(name: "Sophea", greeting: "Hi")

//: ## Function with Variadic Parameters
//: Function that accepts multiple values

func sumNumbers(_ numbers: Int...) -> Int {
    var total = 0
    for number in numbers {
        total += number
    }
    return total
}

let total1 = sumNumbers(1, 2, 3, 4, 5)
let total2 = sumNumbers(10, 20)
print("Total 1: \(total1)")
print("Total 2: \(total2)")

//: ## Function with In-Out Parameters
//: Function that modifies parameters

func swapValues(_ a: inout Int, _ b: inout Int) {
    let temp = a
    a = b
    b = temp
}

var x = 10
var y = 20
print("Before swap: x = \(x), y = \(y)")
swapValues(&x, &y)
print("After swap: x = \(x), y = \(y)")

//: ## Function with Multiple Return Values
//: Function that returns multiple values

func divide(_ a: Int, _ b: Int) -> (quotient: Int, remainder: Int) {
    let quotient = a / b
    let remainder = a % b
    return (quotient, remainder)
}

let result = divide(17, 5)
print("Quotient: \(result.quotient), Remainder: \(result.remainder)")

//: ## Function with Optional Return
//: Function that returns optional value

func findIndex(of value: Int, in array: [Int]) -> Int? {
    for (index, element) in array.enumerated() {
        if element == value {
            return index
        }
    }
    return nil
}

let numbers = [1, 2, 3, 4, 5]
if let index = findIndex(of: 3, in: numbers) {
    print("Found 3 at index: \(index)")
} else {
    print("3 not found")
}

//: ## Function with Throwing
//: Function that can throw errors

enum MathError: Error {
    case divisionByZero
    case negativeSquareRoot
}

func divide(_ a: Double, _ b: Double) throws -> Double {
    if b == 0 {
        throw MathError.divisionByZero
    }
    return a / b
}

do {
    let result = try divide(10.0, 2.0)
    print("Division result: \(result)")
} catch MathError.divisionByZero {
    print("Error: Division by zero")
} catch {
    print("Unknown error: \(error)")
}

//: ## Function with Generic Parameters
//: Function that works with any type

func findMax<T: Comparable>(_ a: T, _ b: T) -> T {
    return a > b ? a : b
}

let maxInt = findMax(10, 20)
let maxString = findMax("apple", "banana")
print("Max int: \(maxInt)")
print("Max string: \(maxString)")

//: ## Function as Parameter
//: Function that takes another function as parameter

func applyOperation(_ a: Int, _ b: Int, operation: (Int, Int) -> Int) -> Int {
    return operation(a, b)
}

let addResult = applyOperation(5, 3) { $0 + $1 }
let multiplyResult = applyOperation(5, 3) { $0 * $1 }
print("Add result: \(addResult)")
print("Multiply result: \(multiplyResult)")

//: ## Function with Closure Parameter
//: Function that takes a closure as parameter

func processNumbers(_ numbers: [Int], closure: (Int) -> Bool) -> [Int] {
    var result: [Int] = []
    for number in numbers {
        if closure(number) {
            result.append(number)
        }
    }
    return result
}

let numbers2 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
let evenNumbers = processNumbers(numbers2) { $0 % 2 == 0 }
let oddNumbers = processNumbers(numbers2) { $0 % 2 != 0 }
print("Even numbers: \(evenNumbers)")
print("Odd numbers: \(oddNumbers)")

//: ## Function with Escaping Closure
//: Function that stores closure for later execution

var completionHandlers: [() -> Void] = []

func storeCompletion(_ handler: @escaping () -> Void) {
    completionHandlers.append(handler)
}

storeCompletion {
    print("First completion")
}

storeCompletion {
    print("Second completion")
}

// Execute stored completions
for handler in completionHandlers {
    handler()
}

//: ## Function with Autoclosure
//: Function that automatically wraps expression in closure

func logIfTrue(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> String) {
    if condition() {
        print(message())
    }
}

let debugMode = true
logIfTrue(debugMode, "Debug message")

//: ## Function with Nested Function
//: Function defined inside another function

func outerFunction(_ x: Int) -> Int {
    func innerFunction(_ y: Int) -> Int {
        return y * 2
    }
    
    return innerFunction(x)
}

let result2 = outerFunction(5)
print("Nested function result: \(result2)")

//: ## Function with Recursion
//: Function that calls itself

func factorial(_ n: Int) -> Int {
    if n <= 1 {
        return 1
    }
    return n * factorial(n - 1)
}

let factorialResult = factorial(5)
print("Factorial of 5: \(factorialResult)")

//: ## Function with Overloading
//: Multiple functions with same name but different parameters

func process(_ value: Int) {
    print("Processing integer: \(value)")
}

func process(_ value: String) {
    print("Processing string: \(value)")
}

func process(_ value: Double) {
    print("Processing double: \(value)")
}

process(42)
process("Hello")
process(3.14)
