//: # 1.3 Operators
//: ## Arithmetic Operators
//: Basic mathematical operations

let a = 10
let b = 3

let addition = a + b        // 13
let subtraction = a - b     // 7
let multiplication = a * b  // 30
let division = a / b        // 3 (integer division)
let remainder = a % b       // 1 (modulo)

print("Addition: \(a) + \(b) = \(addition)")
print("Subtraction: \(a) - \(b) = \(subtraction)")
print("Multiplication: \(a) * \(b) = \(multiplication)")
print("Division: \(a) / \(b) = \(division)")
print("Remainder: \(a) % \(b) = \(remainder)")

//: ## Compound Assignment Operators
//: Combine assignment with operations

var number = 10
print("Initial number: \(number)")

number += 5  // number = number + 5
print("After += 5: \(number)")

number -= 3  // number = number - 3
print("After -= 3: \(number)")

number *= 2  // number = number * 2
print("After *= 2: \(number)")

number /= 4  // number = number / 4
print("After /= 4: \(number)")

number %= 3  // number = number % 3
print("After %= 3: \(number)")

//: ## Comparison Operators
//: Compare values and return boolean results

let x = 10
let y = 20

print("\(x) == \(y): \(x == y)")  // Equal to
print("\(x) != \(y): \(x != y)")  // Not equal to
print("\(x) > \(y): \(x > y)")    // Greater than
print("\(x) < \(y): \(x < y)")    // Less than
print("\(x) >= \(y): \(x >= y)")  // Greater than or equal
print("\(x) <= \(y): \(x <= y)")  // Less than or equal

//: ## Logical Operators
//: Combine boolean values

let isStudent = true
let hasLicense = false
let age = 20

let canDrive = hasLicense && (age >= 18)  // AND operator
let canWork = isStudent || hasLicense    // OR operator
let isNotStudent = !isStudent            // NOT operator

print("Can Drive: \(canDrive)")
print("Can Work: \(canWork)")
print("Is Not Student: \(isNotStudent)")

//: ## String Concatenation
//: Combine strings

let firstName = "Sokha"
let lastName = "Sophea"
let fullName = firstName + " " + lastName

print("Full Name: \(fullName)")

// String interpolation
let age2 = 25
let message = "Hello, \(firstName)! You are \(age2) years old."
print("Message: \(message)")

//: ## Range Operators
//: Create ranges of values

let range1 = 1...5        // Closed range (1, 2, 3, 4, 5)
let range2 = 1..<5        // Half-open range (1, 2, 3, 4)

print("Closed range: \(range1)")
print("Half-open range: \(range2)")

// Using ranges in loops
print("Numbers in closed range:")
for i in range1 {
    print(i)
}

print("Numbers in half-open range:")
for i in range2 {
    print(i)
}

//: ## Nil-Coalescing Operator
//: Provide default values for optionals

var optionalName: String? = nil
let defaultName = "Anonymous"

let displayName = optionalName ?? defaultName
print("Display Name: \(displayName)")

optionalName = "Sokha"
let displayName2 = optionalName ?? defaultName
print("Display Name 2: \(displayName2)")

//: ## Ternary Operator
//: Short form of if-else statement

let score = 85
let grade = score >= 80 ? "Pass" : "Fail"
print("Score: \(score), Grade: \(grade)")

let temperature = 25
let weather = temperature > 20 ? "Warm" : "Cold"
print("Temperature: \(temperature)°C, Weather: \(weather)")

//: ## Operator Precedence
//: Order of operations

let result1 = 2 + 3 * 4        // 14 (multiplication first)
let result2 = (2 + 3) * 4      // 20 (parentheses first)
let result3 = 2 + 3 * 4 - 1    // 13 (multiplication, then addition, then subtraction)

print("2 + 3 * 4 = \(result1)")
print("(2 + 3) * 4 = \(result2)")
print("2 + 3 * 4 - 1 = \(result3)")
