//: # 2.2 Dictionaries
//: ## Creating Dictionaries
//: Different ways to create dictionaries

var ages = ["Sokha": 25, "Sophea": 30, "Dara": 22]  // Dictionary literal
var scores: [String: Int] = [:]                      // Empty dictionary
var grades = Dictionary<String, String>()            // Using initializer

print("Ages: \(ages)")
print("Scores: \(scores)")
print("Grades: \(grades)")

//: ## Dictionary Properties
//: Get information about dictionaries

print("Ages count: \(ages.count)")
print("Ages isEmpty: \(ages.isEmpty)")
print("All keys: \(Array(ages.keys))")
print("All values: \(Array(ages.values))")

//: ## Accessing Dictionary Values
//: Get and set dictionary values

print("Sokha's age: \(ages["Sokha"] ?? 0)")
print("Sophea's age: \(ages["Sophea"] ?? 0)")

// Change values
ages["Sokha"] = 26
ages["Sophea"] = 31

print("After updating ages: \(ages)")

//: ## Adding and Removing Elements
//: Modify dictionary contents

ages["Ratanak"] = 28        // Add new key-value pair
ages["Sokha"] = nil         // Remove key-value pair

print("After adding Ratanak and removing Sokha: \(ages)")

// Remove using removeValue method
let removedAge = ages.removeValue(forKey: "Sophea")
print("Removed Sophea's age: \(removedAge ?? 0)")
print("After removing Sophea: \(ages)")

//: ## Dictionary Iteration
//: Loop through dictionaries

print("Iterating through ages:")
for (name, age) in ages {
    print("\(name) is \(age) years old")
}

print("Iterating through keys:")
for name in ages.keys {
    print("Name: \(name)")
}

print("Iterating through values:")
for age in ages.values {
    print("Age: \(age)")
}

//: ## Dictionary Methods
//: Useful dictionary operations

let names = Array(ages.keys)                    // Get all keys as array
let ageValues = Array(ages.values)              // Get all values as array
let hasKey = ages.keys.contains("Dara")         // Check if key exists

print("Names: \(names)")
print("Age values: \(ageValues)")
print("Has 'Dara' key: \(hasKey)")

//: ## Dictionary Merging
//: Combine dictionaries

var dict1 = ["a": 1, "b": 2]
var dict2 = ["c": 3, "d": 4]

let merged = dict1.merging(dict2) { (current, new) in current }
print("Merged dictionary: \(merged)")

// Merge in place
dict1.merge(dict2) { (current, new) in current }
print("Dict1 after merging: \(dict1)")

//: ## Dictionary Filtering
//: Filter dictionary contents

let filteredAges = ages.filter { $0.value > 25 }
print("Ages greater than 25: \(filteredAges)")

let filteredKeys = ages.filter { $0.key.hasPrefix("S") }
print("Names starting with 'S': \(filteredKeys)")

//: ## Dictionary Transformation
//: Transform dictionary contents

let transformed = ages.mapValues { $0 * 2 }
print("Ages doubled: \(transformed)")

let keyValuePairs = ages.map { "\($0.key): \($0.value)" }
print("Key-value pairs: \(keyValuePairs)")

//: ## Nested Dictionaries
//: Dictionaries within dictionaries

var students = [
    "Sokha": [
        "age": 25,
        "grade": "A",
        "city": "Phnom Penh"
    ],
    "Sophea": [
        "age": 30,
        "grade": "B",
        "city": "Siem Reap"
    ]
]

print("Students: \(students)")
print("Sokha's grade: \(students["Sokha"]?["grade"] ?? "Unknown")")

//: ## Dictionary with Custom Types
//: Using custom types as keys or values

struct Person {
    let name: String
    let age: Int
}

var people: [String: Person] = [
    "student1": Person(name: "Sokha", age: 25),
    "student2": Person(name: "Sophea", age: 30)
]

print("People: \(people)")
print("Student1: \(people["student1"]?.name ?? "Unknown")")
