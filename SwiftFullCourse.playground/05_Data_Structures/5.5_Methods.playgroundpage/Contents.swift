//: # 5.5 Methods
//: ## Instance Methods
//: Methods that belong to instances

class BankAccount {
    var balance: Double
    let accountNumber: String
    
    init(accountNumber: String, initialBalance: Double) {
        self.accountNumber = accountNumber
        self.balance = initialBalance
    }
    
    func deposit(_ amount: Double) {
        balance += amount
        print("Deposited \(amount). New balance: \(balance)")
    }
    
    func withdraw(_ amount: Double) -> Bool {
        if amount <= balance {
            balance -= amount
            print("Withdrew \(amount). New balance: \(balance)")
            return true
        } else {
            print("Insufficient funds")
            return false
        }
    }
    
    func getBalance() -> Double {
        return balance
    }
}

let account = BankAccount(accountNumber: "12345", initialBalance: 1000.0)
account.deposit(500.0)
account.withdraw(200.0)
print("Final balance: \(account.getBalance())")

//: ## Static Methods
//: Methods that belong to the type

struct MathUtils {
    static func add(_ a: Double, _ b: Double) -> Double {
        return a + b
    }
    
    static func subtract(_ a: Double, _ b: Double) -> Double {
        return a - b
    }
    
    static func multiply(_ a: Double, _ b: Double) -> Double {
        return a * b
    }
    
    static func divide(_ a: Double, _ b: Double) -> Double {
        return b != 0 ? a / b : 0
    }
}

let sum = MathUtils.add(10, 5)
let product = MathUtils.multiply(4, 3)
print("Sum: \(sum)")
print("Product: \(product)")

//: ## Mutating Methods
//: Methods that modify instance properties

struct Counter {
    var count: Int = 0
    
    mutating func increment() {
        count += 1
    }
    
    mutating func decrement() {
        count -= 1
    }
    
    mutating func reset() {
        count = 0
    }
    
    mutating func increment(by amount: Int) {
        count += amount
    }
}

var counter = Counter()
print("Initial count: \(counter.count)")

counter.increment()
counter.increment()
print("After incrementing: \(counter.count)")

counter.increment(by: 5)
print("After incrementing by 5: \(counter.count)")

counter.reset()
print("After reset: \(counter.count)")

//: ## Methods with Parameters
//: Methods with various parameter types

class Calculator {
    func add(_ a: Int, _ b: Int) -> Int {
        return a + b
    }
    
    func add(_ a: Double, _ b: Double) -> Double {
        return a + b
    }
    
    func add(_ a: String, _ b: String) -> String {
        return a + b
    }
    
    func calculate(_ operation: String, _ a: Int, _ b: Int) -> Int {
        switch operation {
        case "+":
            return a + b
        case "-":
            return a - b
        case "*":
            return a * b
        case "/":
            return b != 0 ? a / b : 0
        default:
            return 0
        }
    }
}

let calculator = Calculator()
print("Int addition: \(calculator.add(5, 3))")
print("Double addition: \(calculator.add(5.5, 3.2))")
print("String addition: \(calculator.add("Hello", "World"))")
print("Calculation: \(calculator.calculate("+", 10, 5))")

//: ## Methods with Default Parameters
//: Methods with default parameter values

class Greeter {
    func greet(_ name: String, greeting: String = "Hello") {
        print("\(greeting), \(name)!")
    }
    
    func greet(_ name: String, greeting: String = "Hello", punctuation: String = "!") {
        print("\(greeting), \(name)\(punctuation)")
    }
}

let greeter = Greeter()
greeter.greet("Sokha")
greeter.greet("Sophea", greeting: "Hi")
greeter.greet("Dara", greeting: "Good morning", punctuation: ".")

//: ## Methods with Variadic Parameters
//: Methods that accept multiple values

class MathOperations {
    func sum(_ numbers: Int...) -> Int {
        return numbers.reduce(0, +)
    }
    
    func average(_ numbers: Double...) -> Double {
        return numbers.reduce(0, +) / Double(numbers.count)
    }
    
    func max(_ numbers: Int...) -> Int {
        return numbers.max() ?? 0
    }
}

let mathOps = MathOperations()
print("Sum: \(mathOps.sum(1, 2, 3, 4, 5))")
print("Average: \(mathOps.average(1.0, 2.0, 3.0, 4.0, 5.0))")
print("Max: \(mathOps.max(10, 5, 8, 15, 3))")

//: ## Methods with In-Out Parameters
//: Methods that modify parameters

class ArrayUtils {
    func swap<T>(_ a: inout T, _ b: inout T) {
        let temp = a
        a = b
        b = temp
    }
    
    func reverse<T>(_ array: inout [T]) {
        var start = 0
        var end = array.count - 1
        
        while start < end {
            swap(&array[start], &array[end])
            start += 1
            end -= 1
        }
    }
}

let arrayUtils = ArrayUtils()
var numbers = [1, 2, 3, 4, 5]
print("Original: \(numbers)")
arrayUtils.reverse(&numbers)
print("Reversed: \(numbers)")

//: ## Methods with Throwing
//: Methods that can throw errors

enum MathError: Error {
    case divisionByZero
    case negativeSquareRoot
}

class SafeMath {
    func divide(_ a: Double, _ b: Double) throws -> Double {
        if b == 0 {
            throw MathError.divisionByZero
        }
        return a / b
    }
    
    func squareRoot(_ number: Double) throws -> Double {
        if number < 0 {
            throw MathError.negativeSquareRoot
        }
        return sqrt(number)
    }
}

let safeMath = SafeMath()

do {
    let result = try safeMath.divide(10.0, 2.0)
    print("Division result: \(result)")
} catch MathError.divisionByZero {
    print("Error: Division by zero")
} catch {
    print("Unknown error: \(error)")
}

//: ## Methods with Generic Parameters
//: Methods that work with any type

class Container<T> {
    private var items: [T] = []
    
    func add(_ item: T) {
        items.append(item)
    }
    
    func get(at index: Int) -> T? {
        return index < items.count ? items[index] : nil
    }
    
    func count() -> Int {
        return items.count
    }
    
    func map<U>(_ transform: (T) -> U) -> [U] {
        return items.map(transform)
    }
    
    func filter(_ predicate: (T) -> Bool) -> [T] {
        return items.filter(predicate)
    }
}

let stringContainer = Container<String>()
stringContainer.add("Hello")
stringContainer.add("World")
stringContainer.add("Swift")

let lengths = stringContainer.map { $0.count }
let longWords = stringContainer.filter { $0.count > 4 }

print("Lengths: \(lengths)")
print("Long words: \(longWords)")

//: ## Methods with Closures
//: Methods that take closures as parameters

class DataProcessor {
    func process<T>(_ data: [T], transform: (T) -> T) -> [T] {
        return data.map(transform)
    }
    
    func process<T>(_ data: [T], predicate: (T) -> Bool) -> [T] {
        return data.filter(predicate)
    }
    
    func process<T, U>(_ data: [T], transform: (T) -> U) -> [U] {
        return data.map(transform)
    }
}

let processor = DataProcessor()
let numbers = [1, 2, 3, 4, 5]

let doubled = processor.process(numbers) { $0 * 2 }
let evens = processor.process(numbers) { $0 % 2 == 0 }
let strings = processor.process(numbers) { "Number: \($0)" }

print("Doubled: \(doubled)")
print("Evens: \(evens)")
print("Strings: \(strings)")

//: ## Methods with Escaping Closures
//: Methods that store closures for later execution

class TaskManager {
    private var completionHandlers: [() -> Void] = []
    
    func addCompletion(_ handler: @escaping () -> Void) {
        completionHandlers.append(handler)
    }
    
    func executeAll() {
        for handler in completionHandlers {
            handler()
        }
        completionHandlers.removeAll()
    }
}

let taskManager = TaskManager()
taskManager.addCompletion {
    print("Task 1 completed")
}
taskManager.addCompletion {
    print("Task 2 completed")
}

taskManager.executeAll()

//: ## Methods with Autoclosure
//: Methods that automatically wrap expressions in closures

class Logger {
    func logIfTrue(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> String) {
        if condition() {
            print(message())
        }
    }
}

let logger = Logger()
let debugMode = true
logger.logIfTrue(debugMode, "Debug message")

//: ## Methods with Nested Functions
//: Methods that contain nested functions

class MathCalculator {
    func calculate(_ operation: String, _ a: Int, _ b: Int) -> Int {
        func add(_ x: Int, _ y: Int) -> Int {
            return x + y
        }
        
        func subtract(_ x: Int, _ y: Int) -> Int {
            return x - y
        }
        
        func multiply(_ x: Int, _ y: Int) -> Int {
            return x * y
        }
        
        func divide(_ x: Int, _ y: Int) -> Int {
            return y != 0 ? x / y : 0
        }
        
        switch operation {
        case "+":
            return add(a, b)
        case "-":
            return subtract(a, b)
        case "*":
            return multiply(a, b)
        case "/":
            return divide(a, b)
        default:
            return 0
        }
    }
}

let mathCalc = MathCalculator()
print("Addition: \(mathCalc.calculate("+", 10, 5))")
print("Subtraction: \(mathCalc.calculate("-", 10, 5))")
print("Multiplication: \(mathCalc.calculate("*", 10, 5))")
print("Division: \(mathCalc.calculate("/", 10, 5))")

//: ## Methods with Recursion
//: Methods that call themselves

class RecursiveMath {
    func factorial(_ n: Int) -> Int {
        if n <= 1 {
            return 1
        }
        return n * factorial(n - 1)
    }
    
    func fibonacci(_ n: Int) -> Int {
        if n <= 1 {
            return n
        }
        return fibonacci(n - 1) + fibonacci(n - 2)
    }
    
    func power(_ base: Int, _ exponent: Int) -> Int {
        if exponent == 0 {
            return 1
        }
        return base * power(base, exponent - 1)
    }
}

let recursiveMath = RecursiveMath()
print("Factorial of 5: \(recursiveMath.factorial(5))")
print("Fibonacci of 10: \(recursiveMath.fibonacci(10))")
print("2 to the power of 8: \(recursiveMath.power(2, 8))")
