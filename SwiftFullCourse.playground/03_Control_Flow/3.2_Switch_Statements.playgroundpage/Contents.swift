//: # 3.2 Switch Statements
//: ## Basic Switch Statement
//: Alternative to if-else for multiple conditions

let dayOfWeek = "Monday"

switch dayOfWeek {
case "Monday":
    print("Start of work week")
case "Tuesday", "Wednesday", "Thursday":
    print("Mid week")
case "Friday":
    print("End of work week")
case "Saturday", "Sunday":
    print("Weekend")
default:
    print("Unknown day")
}

//: ## Switch with Integers
//: Switch statements with integer values

let score = 85

switch score {
case 90...100:
    print("Grade: A")
case 80..<90:
    print("Grade: B")
case 70..<80:
    print("Grade: C")
case 60..<70:
    print("Grade: D")
case 0..<60:
    print("Grade: F")
default:
    print("Invalid score")
}

//: ## Switch with Characters
//: Switch statements with character values

let grade = "A"

switch grade {
case "A":
    print("Excellent!")
case "B":
    print("Good!")
case "C":
    print("Average!")
case "D":
    print("Below average!")
case "F":
    print("Failed!")
default:
    print("Invalid grade!")
}

//: ## Switch with Ranges
//: Using ranges in switch statements

let temperature = 25

switch temperature {
case ...0:
    print("Freezing!")
case 1...10:
    print("Cold!")
case 11...20:
    print("Cool!")
case 21...30:
    print("Warm!")
case 31...40:
    print("Hot!")
case 41...:
    print("Very hot!")
default:
    print("Unknown temperature!")
}

//: ## Switch with Tuples
//: Switch statements with tuple values

let coordinates = (2, 3)

switch coordinates {
case (0, 0):
    print("At origin")
case (0, _):
    print("On y-axis")
case (_, 0):
    print("On x-axis")
case (-2...2, -2...2):
    print("Inside the square")
default:
    print("Outside the square")
}

//: ## Switch with Value Binding
//: Extract values from switch cases

let point = (2, 0)

switch point {
case (0, 0):
    print("At origin")
case (0, let y):
    print("On y-axis at y = \(y)")
case (let x, 0):
    print("On x-axis at x = \(x)")
case (let x, let y):
    print("At point (\(x), \(y))")
}

//: ## Switch with Where Clauses
//: Add conditions to switch cases

let number = 15

switch number {
case let x where x % 2 == 0:
    print("\(x) is even")
case let x where x % 2 != 0:
    print("\(x) is odd")
default:
    print("Unknown number")
}

//: ## Switch with Enums
//: Switch statements with enum values

enum Direction {
    case north
    case south
    case east
    case west
}

let direction = Direction.north

switch direction {
case .north:
    print("Going north")
case .south:
    print("Going south")
case .east:
    print("Going east")
case .west:
    print("Going west")
}

//: ## Switch with Associated Values
//: Switch statements with enums that have associated values

enum Result {
    case success(String)
    case failure(Int)
    case loading
}

let result = Result.success("Data loaded successfully")

switch result {
case .success(let message):
    print("Success: \(message)")
case .failure(let errorCode):
    print("Failure with error code: \(errorCode)")
case .loading:
    print("Loading...")
}

//: ## Switch with Fallthrough
//: Continue execution to next case

let number2 = 5

switch number2 {
case 5:
    print("Number is 5")
    fallthrough
case 4:
    print("Number is 4 or 5")
    fallthrough
case 3:
    print("Number is 3, 4, or 5")
default:
    print("Number is less than 3")
}

//: ## Switch with Compound Cases
//: Multiple values in a single case

let character = "a"

switch character {
case "a", "e", "i", "o", "u":
    print("Vowel")
case "b", "c", "d", "f", "g", "h", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "v", "w", "x", "y", "z":
    print("Consonant")
case "0"..."9":
    print("Digit")
default:
    print("Special character")
}

//: ## Switch with Optional Values
//: Switch statements with optionals

let optionalValue: Int? = 42

switch optionalValue {
case .none:
    print("Value is nil")
case .some(let value):
    print("Value is \(value)")
}

//: ## Switch with Pattern Matching
//: Advanced pattern matching

let response = (statusCode: 200, message: "OK")

switch response {
case (200...299, let message):
    print("Success: \(message)")
case (400...499, let message):
    print("Client error: \(message)")
case (500...599, let message):
    print("Server error: \(message)")
default:
    print("Unknown response")
}

//: ## Switch with String Patterns
//: Switch statements with string patterns

let filename = "document.pdf"

switch filename {
case let name where name.hasSuffix(".pdf"):
    print("PDF document: \(name)")
case let name where name.hasSuffix(".doc"):
    print("Word document: \(name)")
case let name where name.hasSuffix(".txt"):
    print("Text document: \(name)")
default:
    print("Unknown file type: \(filename)")
}
