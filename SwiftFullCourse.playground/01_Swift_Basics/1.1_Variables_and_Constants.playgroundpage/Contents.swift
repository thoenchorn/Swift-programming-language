//: # 1.1 Variables and Constants
//: ## Variables - var
//: Variables can have their values changed

var name = "Sokha"  // Variable can be changed
name = "Sophea"     // Change value
print("Name: \(name)")

var age = 25
age = 26            // Change value
print("Age: \(age)")

//: ## Constants - let
//: Constants cannot have their values changed

let pi = 3.14159    // Constant cannot be changed
// pi = 3.14        // This will create an error!

let city = "Phnom Penh"
// city = "Siem Reap"  // This will create an error!

print("Pi: \(pi)")
print("City: \(city)")

//: ## Explicit Variable/Constant Declaration
//: Can specify data types explicitly

var score: Int = 100        // Int type
var temperature: Double = 36.5  // Double type
var isStudent: Bool = true     // Bool type
var studentName: String = "Dara"  // String type

print("Score: \(score)")
print("Temperature: \(temperature)")
print("Is Student: \(isStudent)")
print("Student Name: \(studentName)")

//: ## Multiple Declarations
//: Can declare multiple variables/constants at once

var x = 10, y = 20, z = 30
let firstName = "Sokha", lastName = "Sophea"

print("x: \(x), y: \(y), z: \(z)")
print("Full name: \(firstName) \(lastName)")

//: ## Using Type Inference
//: Swift can automatically infer data types

var count = 42          // Swift infers Int
var price = 19.99       // Swift infers Double
var message = "Hello"   // Swift infers String
var isActive = true     // Swift infers Bool

print("Count: \(count) (\(type(of: count)))")
print("Price: \(price) (\(type(of: price)))")
print("Message: \(message) (\(type(of: message)))")
print("Is Active: \(isActive) (\(type(of: isActive)))")

//: ## Declaring Variables Without Initial Values
//: Can declare variables without initial values, but must provide values before use

var studentID: Int
var studentGrade: String

// Provide values before use
studentID = 12345
studentGrade = "A"

print("Student ID: \(studentID)")
print("Student Grade: \(studentGrade)")

//: ## Using Optional Variables
//: Variables that can have values or nil

var optionalName: String? = nil
print("Optional Name: \(optionalName ?? "No name")")

optionalName = "Sokha"
print("Optional Name: \(optionalName ?? "No name")")

//: ## Using Implicitly Unwrapped Optionals
//: Variables that can be nil but don't need to be unwrapped when used

var implicitName: String! = nil
// print(implicitName)  // This will crash if nil

implicitName = "Sophea"
print("Implicit Name: \(implicitName ?? "nil")")

//: ## Using Computed Properties
//: Variables that calculate values automatically

var radius: Double = 5.0
let pi_constant = 3.14159 // Renamed to avoid conflict with global 'pi'
var area: Double {
    return pi_constant * radius * radius
}

print("Radius: \(radius)")
print("Area: \(area)")

radius = 10.0
print("New radius: \(radius)")
print("New area: \(area)")

//: ## Using Property Observers
//: Variables that can track value changes

var temperature2: Double = 20.0 {
    willSet {
        print("Temperature will change from \(temperature2) to \(newValue)")
    }
    didSet {
        print("Temperature changed from \(oldValue) to \(temperature2)")
    }
}

temperature2 = 25.0
temperature2 = 30.0