//: # 1.2 Data Types
//: ## Integers
//: Different types for whole numbers

let smallNumber: Int8 = 127        // 8-bit integer (-128 to 127)
let mediumNumber: Int16 = 32767   // 16-bit integer
let largeNumber: Int32 = 2147483647 // 32-bit integer
let hugeNumber: Int64 = 9223372036854775807 // 64-bit integer
let defaultInt = 42               // Default is Int (platform-dependent, usually Int64)

print("Small Number: \(smallNumber)")
print("Medium Number: \(mediumNumber)")
print("Large Number: \(largeNumber)")
print("Huge Number: \(hugeNumber)")
print("Default Int: \(defaultInt)")

// Unsigned integers (positive whole numbers)
let unsignedSmall: UInt8 = 255    // 0 to 255
let unsignedDefault: UInt = 100   // Default unsigned integer

print("Unsigned Small: \(unsignedSmall)")
print("Unsigned Default: \(unsignedDefault)")

//: ## Floating Point Numbers
//: Float and Double types

let floatNumber: Float = 3.14159      // 32-bit floating point
let doubleNumber: Double = 3.141592653589793  // 64-bit floating point (more precise)

print("Float: \(floatNumber)")
print("Double: \(doubleNumber)")

// Scientific notation
let scientificNumber = 1.23e5  // 1.23 × 10^5 = 123000.0
let smallScientific = 1.23e-4  // 1.23 × 10^-4 = 0.000123

print("Scientific: \(scientificNumber)")
print("Small Scientific: \(smallScientific)")

//: ## Boolean
//: Only true or false values

let isStudent: Bool = true
let isWorking: Bool = false
let hasLicense = true  // Type inference

print("Is Student: \(isStudent)")
print("Is Working: \(isWorking)")
print("Has License: \(hasLicense)")

// Boolean logic
let canDrive = hasLicense && (age >= 18)
let canWork = isStudent || isWorking
let cannotDrive = !canDrive

print("Can Drive: \(canDrive)")
print("Can Work: \(canWork)")
print("Cannot Drive: \(cannotDrive)")

//: ## Strings
//: For storing characters and text

let singleLineString = "Hello, World!"
let multiLineString = """
    This is a multi-line string.
    It can span multiple lines.
    """
let emptyString = ""
let interpolatedString = "The age is \(age)."

print("Single Line: \(singleLineString)")
print("Multi Line: \(multiLineString)")
print("Empty String: \(emptyString.isEmpty)")
print("Interpolated String: \(interpolatedString)")

// String operations
var text = "Swift Programming"
print("Length: \(text.count)")
print("Uppercase: \(text.uppercased())")
print("Lowercase: \(text.lowercased())")
print("Has 'Swift': \(text.contains("Swift"))")

//: ## Characters
//: For storing single characters

let singleCharacter: Character = "A"
let emoji: Character = "😀"
let khmerChar: Character = "ក" // Example of a non-ASCII character

print("Single Character: \(singleCharacter)")
print("Emoji: \(emoji)")
print("Khmer Character: \(khmerChar)")

//: ## Tuples
//: Groups of multiple values together

let person = ("Sokha", 25, "Phnom Penh")
print("Name: \(person.0), Age: \(person.1), City: \(person.2)")

// Named tuples
let product = (name: "Laptop", price: 1200.0, inStock: true)
print("Product Name: \(product.name), Price: \(product.price), In Stock: \(product.inStock)")

// Tuple decomposition
let (studentName, studentAge, studentCity) = person
print("Decomposed - Name: \(studentName), Age: \(studentAge), City: \(studentCity)")

//: ## Optionals
//: Values that can be nil

var optionalString: String? = nil
print("Optional String: \(optionalString ?? "No value")") // Using nil-coalescing operator

optionalString = "Hello, Optional!"
print("Optional String: \(optionalString ?? "No value")")

// Optional binding
if let unwrappedString = optionalString {
    print("Unwrapped String: \(unwrappedString)")
} else {
    print("Optional string is nil.")
}

// Implicitly Unwrapped Optional (use with caution)
var assumedString: String! = "An implicitly unwrapped optional string."
print("Assumed String: \(assumedString)") // No need to unwrap