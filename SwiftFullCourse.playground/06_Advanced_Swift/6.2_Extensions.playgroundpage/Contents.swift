//: # 6.2 Extensions
//: ## Basic Extension
//: Adding functionality to existing types

extension Int {
    func squared() -> Int {
        return self * self
    }
    
    func isEven() -> Bool {
        return self % 2 == 0
    }
}

let number = 5
print("\(number) squared is \(number.squared())")
print("\(number) is even: \(number.isEven())")

//: ## Extension with Computed Properties
//: Adding computed properties to existing types

extension String {
    var isEmail: Bool {
        return self.contains("@") && self.contains(".")
    }
    
    var reversed: String {
        return String(self.reversed())
    }
    
    var wordCount: Int {
        return self.components(separatedBy: " ").count
    }
}

let email = "sokha@example.com"
let text = "Hello World Swift"
print("Is email: \(email.isEmail)")
print("Reversed: \(text.reversed)")
print("Word count: \(text.wordCount)")

//: ## Extension with Methods
//: Adding methods to existing types

extension Array {
    func safeGet(at index: Int) -> Element? {
        return index >= 0 && index < count ? self[index] : nil
    }
    
    func chunked(into size: Int) -> [[Element]] {
        return stride(from: 0, to: count, by: size).map {
            Array(self[$0..<Swift.min($0 + size, count)])
        }
    }
}

let numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9]
print("Safe get at index 2: \(numbers.safeGet(at: 2) ?? 0)")
print("Safe get at index 10: \(numbers.safeGet(at: 10) ?? 0)")
print("Chunked into 3: \(numbers.chunked(into: 3))")

//: ## Extension with Initializers
//: Adding initializers to existing types

extension String {
    init(repeating character: Character, count: Int) {
        self = String(repeating: character, count: count)
    }
    
    init?(from number: Int) {
        guard number > 0 else { return nil }
        self = String(number)
    }
}

let repeatedString = String(repeating: "A", count: 5)
let stringFromNumber = String(from: 42)
print("Repeated string: \(repeatedString)")
print("String from number: \(stringFromNumber ?? "nil")")

//: ## Extension with Nested Types
//: Adding nested types to existing types

extension Int {
    enum Kind {
        case negative, zero, positive
    }
    
    var kind: Kind {
        switch self {
        case 0:
            return .zero
        case let x where x > 0:
            return .positive
        default:
            return .negative
        }
    }
}

let positiveNumber = 5
let negativeNumber = -3
let zero = 0

print("\(positiveNumber) is \(positiveNumber.kind)")
print("\(negativeNumber) is \(negativeNumber.kind)")
print("\(zero) is \(zero.kind)")

//: ## Extension with Protocols
//: Making existing types conform to protocols

protocol Drawable {
    func draw()
}

extension String: Drawable {
    func draw() {
        print("Drawing text: \(self)")
    }
}

let text = "Hello, World!"
text.draw()

//: ## Extension with Protocol Extensions
//: Adding default implementations to protocols

protocol Greetable {
    var name: String { get }
    func greet()
}

extension Greetable {
    func greet() {
        print("Hello, \(name)!")
    }
    
    func formalGreet() {
        print("Good day, \(name)!")
    }
}

struct Person: Greetable {
    let name: String
}

let person = Person(name: "Sokha")
person.greet()
person.formalGreet()

//: ## Extension with Generic Constraints
//: Extensions with generic type constraints

extension Collection where Element: Numeric {
    func sum() -> Element {
        return reduce(0, +)
    }
    
    func average() -> Double where Element: BinaryInteger {
        return Double(sum()) / Double(count)
    }
}

let intArray = [1, 2, 3, 4, 5]
let doubleArray = [1.5, 2.5, 3.5, 4.5, 5.5]

print("Int array sum: \(intArray.sum())")
print("Int array average: \(intArray.average())")
print("Double array sum: \(doubleArray.sum())")

//: ## Extension with Conditional Extensions
//: Extensions with conditions

extension Array where Element: Equatable {
    func removeDuplicates() -> [Element] {
        var result: [Element] = []
        for element in self {
            if !result.contains(element) {
                result.append(element)
            }
        }
        return result
    }
}

let numbersWithDuplicates = [1, 2, 2, 3, 3, 3, 4, 5]
let uniqueNumbers = numbersWithDuplicates.removeDuplicates()
print("Original: \(numbersWithDuplicates)")
print("Unique: \(uniqueNumbers)")

//: ## Extension with Protocol Extensions and Generic Constraints
//: Protocol extensions with generic constraints

protocol Container {
    associatedtype Element
    var count: Int { get }
    func add(_ element: Element)
}

extension Container where Element: Equatable {
    func contains(_ element: Element) -> Bool {
        // This would need actual implementation
        return false
    }
}

struct SetContainer<T: Equatable>: Container {
    typealias Element = T
    private var elements: Set<T> = []
    
    var count: Int {
        return elements.count
    }
    
    func add(_ element: T) {
        elements.insert(element)
    }
    
    func contains(_ element: T) -> Bool {
        return elements.contains(element)
    }
}

let setContainer = SetContainer<Int>()
setContainer.add(1)
setContainer.add(2)
print("Contains 1: \(setContainer.contains(1))")
print("Contains 3: \(setContainer.contains(3))")

//: ## Extension with Protocol Extensions and Default Implementations
//: Protocol extensions with default implementations

protocol Drawable2 {
    func draw()
}

extension Drawable2 {
    func draw() {
        print("Drawing a shape")
    }
    
    func drawWithColor(_ color: String) {
        print("Drawing a shape with color \(color)")
    }
}

struct Square: Drawable2 {
    let side: Double
    
    func draw() {
        print("Drawing a square with side \(side)")
    }
}

let square = Square(side: 5.0)
square.draw()
square.drawWithColor("red")

//: ## Extension with Protocol Extensions and Generic Constraints
//: Protocol extensions with generic constraints

protocol Numeric {
    static func + (lhs: Self, rhs: Self) -> Self
    static func - (lhs: Self, rhs: Self) -> Self
    static func * (lhs: Self, rhs: Self) -> Self
}

extension Numeric {
    func doubled() -> Self {
        return self + self
    }
    
    func squared() -> Self {
        return self * self
    }
}

extension Int: Numeric {}
extension Double: Numeric {}

let intValue: Int = 5
let doubleValue: Double = 3.14

print("Int doubled: \(intValue.doubled())")
print("Int squared: \(intValue.squared())")
print("Double doubled: \(doubleValue.doubled())")
print("Double squared: \(doubleValue.squared())")

//: ## Extension with Protocol Extensions and Conditional Extensions
//: Protocol extensions with conditional extensions

protocol Container2 {
    associatedtype Element
    var count: Int { get }
    func add(_ element: Element)
}

extension Container2 where Element: Equatable {
    func contains(_ element: Element) -> Bool {
        // This would need actual implementation
        return false
    }
}

extension Container2 where Element: Numeric {
    func sum() -> Element {
        // This would need actual implementation
        return self as! Element
    }
}

struct ArrayContainer<T>: Container2 {
    typealias Element = T
    private var elements: [T] = []
    
    var count: Int {
        return elements.count
    }
    
    func add(_ element: T) {
        elements.append(element)
    }
}

let arrayContainer = ArrayContainer<Int>()
arrayContainer.add(1)
arrayContainer.add(2)
arrayContainer.add(3)
print("Array container count: \(arrayContainer.count)")

//: ## Extension with Protocol Extensions and Protocol Inheritance
//: Protocol extensions with protocol inheritance

protocol Animal {
    var name: String { get }
    func makeSound()
}

protocol Pet: Animal {
    var owner: String { get }
    func play()
}

extension Pet {
    func makeSound() {
        print("\(name) makes a sound")
    }
    
    func play() {
        print("\(name) plays with \(owner)")
    }
}

struct Dog: Pet {
    let name: String
    let owner: String
}

let dog = Dog(name: "Buddy", owner: "Sokha")
dog.makeSound()
dog.play()

//: ## Extension with Protocol Extensions and Protocol Composition
//: Protocol extensions with protocol composition

protocol Flyable {
    func fly()
}

protocol Swimmable {
    func swim()
}

protocol Duck: Flyable, Swimmable {
    func quack()
}

extension Duck {
    func fly() {
        print("Duck is flying")
    }
    
    func swim() {
        print("Duck is swimming")
    }
    
    func quack() {
        print("Duck is quacking")
    }
}

struct DuckStruct: Duck {
    // All methods are implemented by the extension
}

let duck = DuckStruct()
duck.fly()
duck.swim()
duck.quack()
