//: # 6.4 Generics
//: ## Basic Generic Function
//: Simple generic function

func swapValues<T>(_ a: inout T, _ b: inout T) {
    let temp = a
    a = b
    b = temp
}

var x = 10
var y = 20
print("Before swap: x = \(x), y = \(y)")
swapValues(&x, &y)
print("After swap: x = \(x), y = \(y)")

var name1 = "Sokha"
var name2 = "Sophea"
print("Before swap: name1 = \(name1), name2 = \(name2)")
swapValues(&name1, &name2)
print("After swap: name1 = \(name1), name2 = \(name2)")

//: ## Generic Function with Constraints
//: Generic function with type constraints

func findMax<T: Comparable>(_ a: T, _ b: T) -> T {
    return a > b ? a : b
}

let maxInt = findMax(10, 20)
let maxString = findMax("apple", "banana")
let maxDouble = findMax(3.14, 2.71)

print("Max int: \(maxInt)")
print("Max string: \(maxString)")
print("Max double: \(maxDouble)")

//: ## Generic Function with Multiple Type Parameters
//: Generic function with multiple type parameters

func combine<T, U>(_ a: T, _ b: U) -> (T, U) {
    return (a, b)
}

let combined = combine("Hello", 42)
print("Combined: \(combined)")

//: ## Generic Struct
//: Generic struct definition

struct Container<T> {
    private var items: [T] = []
    
    mutating func add(_ item: T) {
        items.append(item)
    }
    
    func get(at index: Int) -> T? {
        return index < items.count ? items[index] : nil
    }
    
    var count: Int {
        return items.count
    }
    
    func map<U>(_ transform: (T) -> U) -> [U] {
        return items.map(transform)
    }
}

var stringContainer = Container<String>()
stringContainer.add("Hello")
stringContainer.add("World")
print("String container count: \(stringContainer.count)")

var intContainer = Container<Int>()
intContainer.add(1)
intContainer.add(2)
intContainer.add(3)
print("Int container count: \(intContainer.count)")

//: ## Generic Class
//: Generic class definition

class Stack<T> {
    private var elements: [T] = []
    
    func push(_ element: T) {
        elements.append(element)
    }
    
    func pop() -> T? {
        return elements.popLast()
    }
    
    func peek() -> T? {
        return elements.last
    }
    
    var isEmpty: Bool {
        return elements.isEmpty
    }
    
    var count: Int {
        return elements.count
    }
}

let stack = Stack<Int>()
stack.push(1)
stack.push(2)
stack.push(3)

print("Stack count: \(stack.count)")
print("Peek: \(stack.peek() ?? 0)")
print("Pop: \(stack.pop() ?? 0)")
print("Stack count after pop: \(stack.count)")

//: ## Generic Enum
//: Generic enum definition

enum Result<T, E: Error> {
    case success(T)
    case failure(E)
}

enum NetworkError: Error {
    case noConnection
    case timeout
}

func fetchData() -> Result<String, NetworkError> {
    let random = Int.random(in: 1...10)
    
    if random <= 5 {
        return .success("Data fetched successfully")
    } else {
        return .failure(.noConnection)
    }
}

let result = fetchData()
switch result {
case .success(let data):
    print("Success: \(data)")
case .failure(let error):
    print("Failure: \(error)")
}

//: ## Generic Protocol
//: Generic protocol definition

protocol Container {
    associatedtype Element
    var count: Int { get }
    func add(_ element: Element)
    func get(at index: Int) -> Element?
}

struct ArrayContainer<T>: Container {
    typealias Element = T
    private var items: [T] = []
    
    var count: Int {
        return items.count
    }
    
    func add(_ element: T) {
        items.append(element)
    }
    
    func get(at index: Int) -> T? {
        return index < items.count ? items[index] : nil
    }
}

let arrayContainer = ArrayContainer<Int>()
arrayContainer.add(1)
arrayContainer.add(2)
arrayContainer.add(3)
print("Array container count: \(arrayContainer.count)")

//: ## Generic Protocol with Constraints
//: Generic protocol with type constraints

protocol Comparable {
    func compare(to other: Self) -> ComparisonResult
}

enum ComparisonResult {
    case orderedAscending
    case orderedSame
    case orderedDescending
}

struct Person: Comparable {
    let name: String
    let age: Int
    
    func compare(to other: Person) -> ComparisonResult {
        if age < other.age {
            return .orderedAscending
        } else if age > other.age {
            return .orderedDescending
        } else {
            return .orderedSame
        }
    }
}

let person1 = Person(name: "Sokha", age: 25)
let person2 = Person(name: "Sophea", age: 30)

let comparison = person1.compare(to: person2)
print("Comparison result: \(comparison)")

//: ## Generic Protocol with Associated Types
//: Generic protocol with associated types

protocol Iterator {
    associatedtype Element
    mutating func next() -> Element?
}

struct Countdown: Iterator {
    typealias Element = Int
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

var countdown = Countdown(count: 5)
while let number = countdown.next() {
    print("Countdown: \(number)")
}

//: ## Generic Protocol with Generic Constraints
//: Generic protocol with generic constraints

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

//: ## Generic Protocol with Protocol Extensions
//: Generic protocol with protocol extensions

protocol Drawable {
    func draw()
}

extension Drawable {
    func draw() {
        print("Drawing a shape")
    }
    
    func drawWithColor(_ color: String) {
        print("Drawing a shape with color \(color)")
    }
}

struct Square: Drawable {
    let side: Double
    
    func draw() {
        print("Drawing a square with side \(side)")
    }
}

let square = Square(side: 5.0)
square.draw()
square.drawWithColor("red")

//: ## Generic Protocol with Protocol Extensions and Generic Constraints
//: Generic protocol with protocol extensions and generic constraints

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

struct SetContainer<T: Equatable>: Container2 {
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

//: ## Generic Protocol with Protocol Extensions and Protocol Inheritance
//: Generic protocol with protocol extensions and protocol inheritance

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

//: ## Generic Protocol with Protocol Extensions and Protocol Composition
//: Generic protocol with protocol extensions and protocol composition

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

//: ## Generic Protocol with Protocol Extensions and Conditional Extensions
//: Generic protocol with protocol extensions and conditional extensions

protocol Container3 {
    associatedtype Element
    var count: Int { get }
    func add(_ element: Element)
}

extension Container3 where Element: Equatable {
    func contains(_ element: Element) -> Bool {
        // This would need actual implementation
        return false
    }
}

extension Container3 where Element: Numeric {
    func sum() -> Element {
        // This would need actual implementation
        return self as! Element
    }
}

struct ArrayContainer<T>: Container3 {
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

//: ## Generic Protocol with Protocol Extensions and Protocol Extensions
//: Generic protocol with protocol extensions and protocol extensions

protocol Container4 {
    associatedtype Element
    var count: Int { get }
    func add(_ element: Element)
}

extension Container4 {
    func isEmpty() -> Bool {
        return count == 0
    }
}

extension Container4 where Element: Equatable {
    func contains(_ element: Element) -> Bool {
        // This would need actual implementation
        return false
    }
}

struct SetContainer2<T: Equatable>: Container4 {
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

let setContainer2 = SetContainer2<Int>()
setContainer2.add(1)
setContainer2.add(2)
print("Is empty: \(setContainer2.isEmpty())")
print("Contains 1: \(setContainer2.contains(1))")
print("Contains 3: \(setContainer2.contains(3))")
