//: # 4.2 Closures
//: ## Basic Closure
//: Simple closure syntax

let greet = { (name: String) in
    print("Hello, \(name)!")
}

greet("Sokha")

//: ## Closure with Parameters and Return
//: Closure that takes parameters and returns value

let add = { (a: Int, b: Int) -> Int in
    return a + b
}

let sum = add(5, 3)
print("Sum: \(sum)")

//: ## Closure with Shorthand Syntax
//: Using shorthand parameter names

let numbers = [1, 2, 3, 4, 5]
let doubled = numbers.map { $0 * 2 }
let evens = numbers.filter { $0 % 2 == 0 }
let sum2 = numbers.reduce(0, +)

print("Original: \(numbers)")
print("Doubled: \(doubled)")
print("Evens: \(evens)")
print("Sum: \(sum2)")

//: ## Closure with Trailing Syntax
//: Closure as last parameter

func processNumbers(_ numbers: [Int], operation: (Int) -> Int) -> [Int] {
    return numbers.map(operation)
}

let numbers2 = [1, 2, 3, 4, 5]
let squared = processNumbers(numbers2) { $0 * $0 }
let tripled = processNumbers(numbers2) { $0 * 3 }

print("Squared: \(squared)")
print("Tripled: \(tripled)")

//: ## Closure with Multiple Parameters
//: Closure with multiple parameters

let multiply = { (a: Int, b: Int) -> Int in
    return a * b
}

let product = multiply(4, 5)
print("Product: \(product)")

//: ## Closure with No Parameters
//: Closure that takes no parameters

let sayHello = {
    print("Hello from closure!")
}

sayHello()

//: ## Closure with No Return Value
//: Closure that doesn't return anything

let printNumber = { (number: Int) in
    print("Number: \(number)")
}

printNumber(42)

//: ## Closure with Type Annotation
//: Explicitly typed closure

let divide: (Double, Double) -> Double = { (a, b) in
    return a / b
}

let result = divide(10.0, 2.0)
print("Division result: \(result)")

//: ## Closure with Optional Return
//: Closure that returns optional value

let findFirst = { (numbers: [Int], predicate: (Int) -> Bool) -> Int? in
    for number in numbers {
        if predicate(number) {
            return number
        }
    }
    return nil
}

let numbers3 = [1, 2, 3, 4, 5]
if let firstEven = findFirst(numbers3, { $0 % 2 == 0 }) {
    print("First even number: \(firstEven)")
}

//: ## Closure with Capturing Values
//: Closure that captures values from surrounding scope

func makeCounter() -> () -> Int {
    var count = 0
    return {
        count += 1
        return count
    }
}

let counter = makeCounter()
print("Count: \(counter())")
print("Count: \(counter())")
print("Count: \(counter())")

//: ## Closure with Weak Reference
//: Avoid retain cycles with weak references

class Person {
    let name: String
    var closure: (() -> Void)?
    
    init(name: String) {
        self.name = name
    }
    
    func setupClosure() {
        closure = { [weak self] in
            guard let self = self else { return }
            print("\(self.name) is still alive!")
        }
    }
    
    deinit {
        print("\(name) is being deallocated")
    }
}

var person: Person? = Person(name: "Sokha")
person?.setupClosure()
person?.closure?()
person = nil

//: ## Closure with Escaping
//: Closure that is called after function returns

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

//: ## Closure with Autoclosure
//: Closure that automatically wraps expression

func logIfTrue(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> String) {
    if condition() {
        print(message())
    }
}

let debugMode = true
logIfTrue(debugMode, "Debug message")

//: ## Closure with Higher-Order Functions
//: Using closures with higher-order functions

let numbers4 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Map - transform each element
let squared = numbers4.map { $0 * $0 }
print("Squared: \(squared)")

// Filter - select elements that meet condition
let evens = numbers4.filter { $0 % 2 == 0 }
print("Evens: \(evens)")

// Reduce - combine all elements
let sum = numbers4.reduce(0, +)
print("Sum: \(sum)")

// Sorted - sort elements
let sorted = numbers4.sorted { $0 > $1 }
print("Sorted descending: \(sorted)")

//: ## Closure with Custom Higher-Order Function
//: Creating custom higher-order function

func customMap<T, U>(_ array: [T], transform: (T) -> U) -> [U] {
    var result: [U] = []
    for element in array {
        result.append(transform(element))
    }
    return result
}

let strings = ["1", "2", "3", "4", "5"]
let integers = customMap(strings) { Int($0) ?? 0 }
print("Strings: \(strings)")
print("Integers: \(integers)")

//: ## Closure with Error Handling
//: Closure that can throw errors

enum ValidationError: Error {
    case empty
    case tooShort
}

let validateName = { (name: String) throws -> String in
    if name.isEmpty {
        throw ValidationError.empty
    }
    if name.count < 2 {
        throw ValidationError.tooShort
    }
    return name
}

do {
    let validName = try validateName("Sokha")
    print("Valid name: \(validName)")
} catch ValidationError.empty {
    print("Error: Name is empty")
} catch ValidationError.tooShort {
    print("Error: Name is too short")
} catch {
    print("Unknown error: \(error)")
}

//: ## Closure with Generic Parameters
//: Closure that works with any type

let findMax = { <T: Comparable>(_ a: T, _ b: T) -> T in
    return a > b ? a : b
}

let maxInt = findMax(10, 20)
let maxString = findMax("apple", "banana")
print("Max int: \(maxInt)")
print("Max string: \(maxString)")

//: ## Closure with Multiple Return Values
//: Closure that returns multiple values

let divideWithRemainder = { (a: Int, b: Int) -> (quotient: Int, remainder: Int) in
    return (a / b, a % b)
}

let divisionResult = divideWithRemainder(17, 5)
print("Quotient: \(divisionResult.quotient), Remainder: \(divisionResult.remainder)")

//: ## Closure with Nested Closures
//: Closure defined inside another closure

let outerClosure = { (x: Int) -> Int in
    let innerClosure = { (y: Int) -> Int in
        return y * 2
    }
    return innerClosure(x)
}

let result2 = outerClosure(5)
print("Nested closure result: \(result2)")
