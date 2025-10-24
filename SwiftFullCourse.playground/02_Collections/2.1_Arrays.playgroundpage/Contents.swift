//: # 2.1 Arrays
//: ## Creating Arrays
//: Different ways to create arrays

var numbers = [1, 2, 3, 4, 5]                    // Array literal
var fruits: [String] = ["Apple", "Banana", "Orange"]  // Explicit type
var emptyArray: [Int] = []                        // Empty array
var zeros = Array(repeating: 0, count: 5)         // Array with repeated values

print("Numbers: \(numbers)")
print("Fruits: \(fruits)")
print("Empty Array: \(emptyArray)")
print("Zeros: \(zeros)")

//: ## Array Properties
//: Get information about arrays

print("Numbers count: \(numbers.count)")
print("Numbers isEmpty: \(numbers.isEmpty)")
print("First element: \(numbers.first ?? 0)")
print("Last element: \(numbers.last ?? 0)")

//: ## Accessing Array Elements
//: Get and set array elements

print("First element: \(numbers[0])")
print("Second element: \(numbers[1])")
print("Last element: \(numbers[numbers.count - 1])")

// Change elements
numbers[0] = 10
print("After changing first element: \(numbers)")

//: ## Adding Elements
//: Add elements to arrays

numbers.append(6)                    // Add to end
numbers.insert(0, at: 0)             // Insert at beginning
numbers += [7, 8, 9]                 // Add multiple elements

print("After adding elements: \(numbers)")

//: ## Removing Elements
//: Remove elements from arrays

let removedFirst = numbers.removeFirst()  // Remove and return first
let removedLast = numbers.removeLast()    // Remove and return last
let removedAt = numbers.remove(at: 2)     // Remove at specific index

print("Removed first: \(removedFirst)")
print("Removed last: \(removedLast)")
print("Removed at index 2: \(removedAt)")
print("After removing: \(numbers)")

//: ## Array Iteration
//: Loop through arrays

print("Iterating through numbers:")
for number in numbers {
    print("Number: \(number)")
}

print("Iterating with index:")
for (index, number) in numbers.enumerated() {
    print("Index \(index): \(number)")
}

//: ## Array Methods
//: Useful array operations

let doubled = numbers.map { $0 * 2 }           // Transform each element
let evens = numbers.filter { $0 % 2 == 0 }     // Filter elements
let sum = numbers.reduce(0, +)                 // Reduce to single value

print("Original: \(numbers)")
print("Doubled: \(doubled)")
print("Even numbers: \(evens)")
print("Sum: \(sum)")

//: ## Array Sorting
//: Sort arrays

var unsortedNumbers = [5, 2, 8, 1, 9, 3]
let sortedAscending = unsortedNumbers.sorted()     // Sort ascending
let sortedDescending = unsortedNumbers.sorted(by: >) // Sort descending

print("Unsorted: \(unsortedNumbers)")
print("Ascending: \(sortedAscending)")
print("Descending: \(sortedDescending)")

// Sort in place
unsortedNumbers.sort()
print("Sorted in place: \(unsortedNumbers)")

//: ## Multi-dimensional Arrays
//: Arrays of arrays

var matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

print("Matrix:")
for row in matrix {
    print(row)
}

print("Element at [1][1]: \(matrix[1][1])")

//: ## Array Slicing
//: Get portions of arrays

let slice = numbers[1...3]  // Get elements from index 1 to 3
print("Slice: \(slice)")

let firstThree = numbers.prefix(3)  // Get first 3 elements
let lastThree = numbers.suffix(3)   // Get last 3 elements

print("First three: \(Array(firstThree))")
print("Last three: \(Array(lastThree))")
