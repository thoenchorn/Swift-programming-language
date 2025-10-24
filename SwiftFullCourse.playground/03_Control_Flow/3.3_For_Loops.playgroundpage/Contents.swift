//: # 3.3 For Loops
//: ## Basic For-In Loop
//: Iterate through a range

for i in 1...5 {
    print("Number: \(i)")
}

//: ## For-In Loop with Range
//: Different range types

for i in 1..<5 {
    print("Number: \(i)")
}

for i in stride(from: 0, to: 10, by: 2) {
    print("Even number: \(i)")
}

for i in stride(from: 10, to: 0, by: -1) {
    print("Countdown: \(i)")
}

//: ## For-In Loop with Arrays
//: Iterate through array elements

let fruits = ["Apple", "Banana", "Orange", "Grape"]

for fruit in fruits {
    print("Fruit: \(fruit)")
}

//: ## For-In Loop with Array Indices
//: Access both index and value

for (index, fruit) in fruits.enumerated() {
    print("Index \(index): \(fruit)")
}

//: ## For-In Loop with Dictionaries
//: Iterate through dictionary key-value pairs

let ages = ["Sokha": 25, "Sophea": 30, "Dara": 22]

for (name, age) in ages {
    print("\(name) is \(age) years old")
}

//: ## For-In Loop with Sets
//: Iterate through set elements

let numbers: Set = [1, 2, 3, 4, 5]

for number in numbers {
    print("Number: \(number)")
}

//: ## For-In Loop with Strings
//: Iterate through string characters

let text = "Hello"

for character in text {
    print("Character: \(character)")
}

//: ## For-In Loop with String Indices
//: Access string characters with indices

for index in text.indices {
    print("Character at \(index): \(text[index])")
}

//: ## For-In Loop with Stride
//: Custom step sizes

for i in stride(from: 0, through: 20, by: 5) {
    print("Multiple of 5: \(i)")
}

for i in stride(from: 100, through: 0, by: -10) {
    print("Countdown by 10: \(i)")
}

//: ## For-In Loop with Where Clause
//: Filter elements during iteration

let numbers2 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

for number in numbers2 where number % 2 == 0 {
    print("Even number: \(number)")
}

for number in numbers2 where number > 5 {
    print("Number greater than 5: \(number)")
}

//: ## For-In Loop with Nested Loops
//: Loops inside other loops

for i in 1...3 {
    for j in 1...3 {
        print("i: \(i), j: \(j)")
    }
}

//: ## For-In Loop with Break
//: Exit loop early

for i in 1...10 {
    if i == 5 {
        break
    }
    print("Number: \(i)")
}

//: ## For-In Loop with Continue
//: Skip current iteration

for i in 1...10 {
    if i % 2 == 0 {
        continue
    }
    print("Odd number: \(i)")
}

//: ## For-In Loop with Labels
//: Control nested loops with labels

outerLoop: for i in 1...3 {
    innerLoop: for j in 1...3 {
        if i == 2 && j == 2 {
            break outerLoop
        }
        print("i: \(i), j: \(j)")
    }
}

//: ## For-In Loop with Complex Data
//: Iterate through complex data structures

struct Person {
    let name: String
    let age: Int
}

let people = [
    Person(name: "Sokha", age: 25),
    Person(name: "Sophea", age: 30),
    Person(name: "Dara", age: 22)
]

for person in people {
    print("\(person.name) is \(person.age) years old")
}

//: ## For-In Loop with Optional Values
//: Handle optional values in loops

let optionalNumbers: [Int?] = [1, nil, 3, nil, 5]

for number in optionalNumbers {
    if let number = number {
        print("Number: \(number)")
    } else {
        print("Number is nil")
    }
}

//: ## For-In Loop with Pattern Matching
//: Use pattern matching in loops

let responses = [(200, "OK"), (404, "Not Found"), (500, "Server Error")]

for (code, message) in responses {
    print("Status \(code): \(message)")
}

//: ## For-In Loop with Enums
//: Iterate through enum cases

enum Direction: CaseIterable {
    case north, south, east, west
}

for direction in Direction.allCases {
    print("Direction: \(direction)")
}

//: ## For-In Loop with Custom Iterator
//: Create custom iteration behavior

struct Countdown: Sequence, IteratorProtocol {
    var count: Int
    
    mutating func next() -> Int? {
        if count == 0 {
            return nil
        } else {
            defer { count -= 1 }
            return count
        }
    }
}

let countdown = Countdown(count: 5)
for number in countdown {
    print("Countdown: \(number)")
}
