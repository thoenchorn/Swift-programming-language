//: # 3.1 If/Else Statements
//: ## Basic If Statement
//: Execute code conditionally

let age = 18
if age >= 18 {
    print("You are an adult")
}

//: ## If-Else Statement
//: Execute different code based on condition

let score = 85
if score >= 80 {
    print("You passed!")
} else {
    print("You failed!")
}

//: ## If-Else If-Else Statement
//: Multiple conditions

let temperature = 25
if temperature > 30 {
    print("It's hot!")
} else if temperature > 20 {
    print("It's warm!")
} else if temperature > 10 {
    print("It's cool!")
} else {
    print("It's cold!")
}

//: ## Nested If Statements
//: If statements inside other if statements

let isStudent = true
let hasLicense = true
let age2 = 20

if isStudent {
    if hasLicense {
        if age2 >= 18 {
            print("Student with license can drive!")
        } else {
            print("Student is too young to drive!")
        }
    } else {
        print("Student needs a license to drive!")
    }
} else {
    print("Not a student!")
}

//: ## Logical Operators in Conditions
//: Combine multiple conditions

let isWeekend = false
let isHoliday = true
let isWorking = false

if isWeekend || isHoliday {
    print("It's a day off!")
} else if isWorking {
    print("Working day!")
} else {
    print("Regular day!")
}

// AND operator
let hasMoney = true
let hasTime = true

if hasMoney && hasTime {
    print("You can go shopping!")
} else {
    print("You can't go shopping!")
}

//: ## Optional Binding with If
//: Safely unwrap optionals

var optionalName: String? = "Sokha"
var optionalAge: Int? = 25

if let name = optionalName {
    print("Name is \(name)")
} else {
    print("Name is nil")
}

if let name = optionalName, let age = optionalAge {
    print("Name: \(name), Age: \(age)")
} else {
    print("Either name or age is nil")
}

//: ## Guard Statements
//: Early exit from function

func checkAge(_ age: Int?) -> String {
    guard let age = age else {
        return "Age is required"
    }
    
    guard age >= 0 else {
        return "Age must be positive"
    }
    
    guard age < 150 else {
        return "Age seems unrealistic"
    }
    
    return "Valid age: \(age)"
}

print(checkAge(25))
print(checkAge(nil))
print(checkAge(-5))
print(checkAge(200))

//: ## Ternary Operator
//: Short form of if-else

let grade = 85
let result = grade >= 80 ? "Pass" : "Fail"
print("Result: \(result)")

let weather = "sunny"
let activity = weather == "sunny" ? "Go outside" : "Stay inside"
print("Activity: \(activity)")

//: ## Switch Statement (Basic)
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

//: ## Range Conditions
//: Using ranges in conditions

let number = 15

if number >= 1 && number <= 10 {
    print("Number is between 1 and 10")
} else if number >= 11 && number <= 20 {
    print("Number is between 11 and 20")
} else {
    print("Number is outside range")
}

//: ## String Conditions
//: Working with string conditions

let name = "Sokha"

if name.hasPrefix("S") {
    print("Name starts with S")
}

if name.hasSuffix("a") {
    print("Name ends with a")
}

if name.count > 4 {
    print("Name is longer than 4 characters")
} else {
    print("Name is 4 characters or shorter")
}

//: ## Boolean Conditions
//: Working with boolean values

let isLoggedIn = true
let hasPermission = false

if isLoggedIn {
    if hasPermission {
        print("Access granted!")
    } else {
        print("Access denied - no permission")
    }
} else {
    print("Please log in first")
}

//: ## Complex Conditions
//: Combining multiple conditions

let userAge = 25
let hasLicense = true
let isWeekend = false
let hasCar = true

if userAge >= 18 && hasLicense {
    if isWeekend {
        print("You can drive on the weekend!")
    } else if hasCar {
        print("You can drive to work!")
    } else {
        print("You can drive, but you need a car!")
    }
} else if userAge < 18 {
    print("You're too young to drive!")
} else {
    print("You need a license to drive!")
}
