//: # 2.3 Sets
//: ## Creating Sets
//: Different ways to create sets

var numbers = Set([1, 2, 3, 4, 5])              // Set literal
var fruits: Set<String> = ["Apple", "Banana", "Orange"]  // Explicit type
var emptySet: Set<Int> = []                      // Empty set
var repeatedSet = Set([1, 1, 2, 2, 3, 3])       // Duplicates removed

print("Numbers: \(numbers)")
print("Fruits: \(fruits)")
print("Empty Set: \(emptySet)")
print("Repeated Set: \(repeatedSet)")

//: ## Set Properties
//: Get information about sets

print("Numbers count: \(numbers.count)")
print("Numbers isEmpty: \(numbers.isEmpty)")
print("First element: \(numbers.first ?? 0)")

//: ## Adding and Removing Elements
//: Modify set contents

numbers.insert(6)                    // Add element
numbers.insert(1)                    // Adding duplicate (no effect)
numbers.remove(3)                    // Remove element
numbers.remove(10)                   // Remove non-existent element (returns nil)

print("After modifications: \(numbers)")

//: ## Set Operations
//: Union, intersection, and difference operations

let set1: Set = [1, 2, 3, 4, 5]
let set2: Set = [4, 5, 6, 7, 8]

let union = set1.union(set2)                    // All elements from both sets
let intersection = set1.intersection(set2)      // Common elements
let difference = set1.subtracting(set2)         // Elements in set1 but not in set2
let symmetricDifference = set1.symmetricDifference(set2)  // Elements in either set but not both

print("Set1: \(set1)")
print("Set2: \(set2)")
print("Union: \(union)")
print("Intersection: \(intersection)")
print("Difference: \(difference)")
print("Symmetric Difference: \(symmetricDifference)")

//: ## Set Relationships
//: Check relationships between sets

let setA: Set = [1, 2, 3]
let setB: Set = [1, 2, 3, 4, 5]
let setC: Set = [1, 2, 3]

print("SetA: \(setA)")
print("SetB: \(setB)")
print("SetC: \(setC)")

print("SetA is subset of SetB: \(setA.isSubset(of: setB))")
print("SetB is superset of SetA: \(setB.isSuperset(of: setA))")
print("SetA is equal to SetC: \(setA == setC)")
print("SetA is disjoint with SetB: \(setA.isDisjoint(with: setB))")

//: ## Set Iteration
//: Loop through sets

print("Iterating through numbers:")
for number in numbers {
    print("Number: \(number)")
}

print("Iterating through sorted numbers:")
for number in numbers.sorted() {
    print("Number: \(number)")
}

//: ## Set Methods
//: Useful set operations

let hasElement = numbers.contains(5)              // Check if element exists
let filtered = numbers.filter { $0 > 3 }         // Filter elements
let mapped = numbers.map { $0 * 2 }              // Transform elements

print("Has element 5: \(hasElement)")
print("Filtered (> 3): \(filtered)")
print("Mapped (* 2): \(mapped)")

//: ## Set with Custom Types
//: Using custom types in sets

struct Student {
    let name: String
    let age: Int
}

// For custom types to work in sets, they must conform to Hashable
extension Student: Hashable {
    func hash(into hasher: inout Hasher) {
        hasher.combine(name)
        hasher.combine(age)
    }
}

var students: Set<Student> = [
    Student(name: "Sokha", age: 25),
    Student(name: "Sophea", age: 30),
    Student(name: "Dara", age: 22)
]

print("Students: \(students)")
print("Student count: \(students.count)")

//: ## Set Performance
//: Sets are optimized for fast lookups

let largeSet = Set(1...10000)
let startTime = Date()

// Fast lookup in set
let hasNumber = largeSet.contains(5000)

let endTime = Date()
let timeInterval = endTime.timeIntervalSince(startTime)

print("Has number 5000: \(hasNumber)")
print("Lookup time: \(timeInterval) seconds")

//: ## Set with String Elements
//: Working with string sets

var programmingLanguages: Set<String> = ["Swift", "Python", "JavaScript", "Java"]
var webLanguages: Set<String> = ["JavaScript", "HTML", "CSS", "Python"]

print("Programming Languages: \(programmingLanguages)")
print("Web Languages: \(webLanguages)")

let commonLanguages = programmingLanguages.intersection(webLanguages)
let onlyProgramming = programmingLanguages.subtracting(webLanguages)
let allLanguages = programmingLanguages.union(webLanguages)

print("Common Languages: \(commonLanguages)")
print("Only Programming: \(onlyProgramming)")
print("All Languages: \(allLanguages)")
