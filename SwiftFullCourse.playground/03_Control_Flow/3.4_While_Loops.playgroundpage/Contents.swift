//: # 3.4 While Loops
//: ## Basic While Loop
//: Execute code while condition is true

var count = 1
while count <= 5 {
    print("Count: \(count)")
    count += 1
}

//: ## While Loop with Condition
//: Loop until condition becomes false

var number = 10
while number > 0 {
    print("Number: \(number)")
    number -= 1
}

//: ## While Loop with User Input Simulation
//: Simulate user input validation

var userInput = "yes"
var attempts = 0

while userInput.lowercased() != "quit" && attempts < 3 {
    print("Attempt \(attempts + 1): Enter 'quit' to exit")
    // Simulate user input
    if attempts == 2 {
        userInput = "quit"
    } else {
        userInput = "continue"
    }
    attempts += 1
}

//: ## While Loop with Break
//: Exit loop early with break

var counter = 1
while counter <= 10 {
    if counter == 5 {
        print("Breaking at 5")
        break
    }
    print("Counter: \(counter)")
    counter += 1
}

//: ## While Loop with Continue
//: Skip current iteration with continue

var number2 = 0
while number2 < 10 {
    number2 += 1
    if number2 % 2 == 0 {
        continue
    }
    print("Odd number: \(number2)")
}

//: ## While Loop with Multiple Conditions
//: Complex conditions in while loop

var x = 0
var y = 10

while x < 5 && y > 5 {
    print("x: \(x), y: \(y)")
    x += 1
    y -= 1
}

//: ## While Loop with Optional Values
//: Handle optional values in while loop

var optionalValue: Int? = 10
while let value = optionalValue {
    print("Value: \(value)")
    if value <= 0 {
        optionalValue = nil
    } else {
        optionalValue = value - 1
    }
}

//: ## While Loop with Array Processing
//: Process array elements with while loop

var numbers = [1, 2, 3, 4, 5]
var index = 0

while index < numbers.count {
    print("Number at index \(index): \(numbers[index])")
    index += 1
}

//: ## While Loop with String Processing
//: Process string characters with while loop

var text = "Hello"
var textIndex = text.startIndex

while textIndex < text.endIndex {
    print("Character: \(text[textIndex])")
    textIndex = text.index(after: textIndex)
}

//: ## While Loop with Dictionary Processing
//: Process dictionary with while loop

var ages = ["Sokha": 25, "Sophea": 30, "Dara": 22]
var keys = Array(ages.keys)
var keyIndex = 0

while keyIndex < keys.count {
    let key = keys[keyIndex]
    if let age = ages[key] {
        print("\(key) is \(age) years old")
    }
    keyIndex += 1
}

//: ## While Loop with Nested Loops
//: Nested while loops

var i = 1
while i <= 3 {
    var j = 1
    while j <= 3 {
        print("i: \(i), j: \(j)")
        j += 1
    }
    i += 1
}

//: ## While Loop with Labels
//: Control nested loops with labels

var outerCount = 1
outerLoop: while outerCount <= 3 {
    var innerCount = 1
    innerLoop: while innerCount <= 3 {
        if outerCount == 2 && innerCount == 2 {
            break outerLoop
        }
        print("outer: \(outerCount), inner: \(innerCount)")
        innerCount += 1
    }
    outerCount += 1
}

//: ## While Loop with Error Handling
//: Handle errors in while loop

var attempts = 0
var success = false

while !success && attempts < 3 {
    attempts += 1
    print("Attempt \(attempts)")
    
    // Simulate operation that might fail
    let random = Int.random(in: 1...10)
    if random > 7 {
        success = true
        print("Success!")
    } else {
        print("Failed, trying again...")
    }
}

//: ## While Loop with Timer Simulation
//: Simulate timer with while loop

var seconds = 5
print("Timer starting...")

while seconds > 0 {
    print("\(seconds) seconds remaining")
    seconds -= 1
    // In real code, you might use sleep or timer
}

print("Timer finished!")

//: ## While Loop with Data Processing
//: Process data with while loop

var data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
var processedCount = 0

while processedCount < data.count {
    let currentValue = data[processedCount]
    if currentValue % 2 == 0 {
        print("Processing even number: \(currentValue)")
    } else {
        print("Processing odd number: \(currentValue)")
    }
    processedCount += 1
}

//: ## While Loop with State Machine
//: Implement state machine with while loop

enum State {
    case idle
    case running
    case paused
    case stopped
}

var currentState = State.idle
var stateCount = 0

while currentState != State.stopped && stateCount < 10 {
    switch currentState {
    case .idle:
        print("State: Idle")
        currentState = .running
    case .running:
        print("State: Running")
        currentState = .paused
    case .paused:
        print("State: Paused")
        currentState = .stopped
    case .stopped:
        print("State: Stopped")
    }
    stateCount += 1
}
