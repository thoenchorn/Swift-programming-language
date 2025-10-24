//: # 6.1 Protocols
//: ## Basic Protocol
//: Simple protocol definition

protocol Drawable {
    func draw()
}

struct Circle: Drawable {
    let radius: Double
    
    func draw() {
        print("Drawing a circle with radius \(radius)")
    }
}

let circle = Circle(radius: 5.0)
circle.draw()

//: ## Protocol with Properties
//: Protocol with property requirements

protocol Shape {
    var area: Double { get }
    var perimeter: Double { get }
}

struct Rectangle: Shape {
    let width: Double
    let height: Double
    
    var area: Double {
        return width * height
    }
    
    var perimeter: Double {
        return 2 * (width + height)
    }
}

let rectangle = Rectangle(width: 10.0, height: 5.0)
print("Area: \(rectangle.area)")
print("Perimeter: \(rectangle.perimeter)")

//: ## Protocol with Methods
//: Protocol with method requirements

protocol Movable {
    func move(to point: (x: Double, y: Double))
    func move(by delta: (x: Double, y: Double))
}

struct Point: Movable {
    var x: Double
    var y: Double
    
    func move(to point: (x: Double, y: Double)) {
        x = point.x
        y = point.y
    }
    
    func move(by delta: (x: Double, y: Double)) {
        x += delta.x
        y += delta.y
    }
}

var point = Point(x: 0, y: 0)
point.move(to: (x: 10, y: 20))
print("Point after move to: (\(point.x), \(point.y))")

point.move(by: (x: 5, y: -5))
print("Point after move by: (\(point.x), \(point.y))")

//: ## Protocol with Initializers
//: Protocol with initializer requirements

protocol Initializable {
    init(value: Int)
}

struct Number: Initializable {
    let value: Int
    
    init(value: Int) {
        self.value = value
    }
}

let number = Number(value: 42)
print("Number value: \(number.value)")

//: ## Protocol with Associated Types
//: Protocol with associated types

protocol Container {
    associatedtype Item
    var count: Int { get }
    func add(_ item: Item)
    func get(at index: Int) -> Item?
}

struct ArrayContainer<T>: Container {
    typealias Item = T
    private var items: [T] = []
    
    var count: Int {
        return items.count
    }
    
    func add(_ item: T) {
        items.append(item)
    }
    
    func get(at index: Int) -> T? {
        return index < items.count ? items[index] : nil
    }
}

let stringContainer = ArrayContainer<String>()
stringContainer.add("Hello")
stringContainer.add("World")
print("Container count: \(stringContainer.count)")

//: ## Protocol with Generic Constraints
//: Protocol with generic type constraints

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

//: ## Protocol with Optional Requirements
//: Protocol with optional requirements

@objc protocol OptionalProtocol {
    @objc optional func requiredMethod()
    @objc optional var optionalProperty: String { get }
}

class OptionalClass: NSObject, OptionalProtocol {
    // Optional methods don't need to be implemented
}

let optionalInstance = OptionalClass()
optionalInstance.requiredMethod?()
print("Optional property: \(optionalInstance.optionalProperty ?? "nil")")

//: ## Protocol with Protocol Composition
//: Protocol that combines multiple protocols

protocol Flyable {
    func fly()
}

protocol Swimmable {
    func swim()
}

protocol Duck: Flyable, Swimmable {
    func quack()
}

struct DuckStruct: Duck {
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

let duck = DuckStruct()
duck.fly()
duck.swim()
duck.quack()

//: ## Protocol with Protocol Inheritance
//: Protocol that inherits from another protocol

protocol Animal {
    var name: String { get }
    func makeSound()
}

protocol Pet: Animal {
    var owner: String { get }
    func play()
}

struct Dog: Pet {
    let name: String
    let owner: String
    
    func makeSound() {
        print("\(name) barks")
    }
    
    func play() {
        print("\(name) plays with \(owner)")
    }
}

let dog = Dog(name: "Buddy", owner: "Sokha")
dog.makeSound()
dog.play()

//: ## Protocol with Protocol Extensions
//: Protocol with default implementations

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

struct Person2: Greetable {
    let name: String
}

let person2 = Person2(name: "Sokha")
person2.greet()
person2.formalGreet()

//: ## Protocol with Conditional Extensions
//: Protocol extensions with conditions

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

//: ## Protocol with Protocol Witnesses
//: Protocol with witness requirements

protocol Equatable {
    static func == (lhs: Self, rhs: Self) -> Bool
}

struct Point2D: Equatable {
    let x: Double
    let y: Double
    
    static func == (lhs: Point2D, rhs: Point2D) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y
    }
}

let point1 = Point2D(x: 1, y: 2)
let point2 = Point2D(x: 1, y: 2)
let point3 = Point2D(x: 3, y: 4)

print("Point1 == Point2: \(point1 == point2)")
print("Point1 == Point3: \(point1 == point3)")

//: ## Protocol with Protocol Extensions and Default Implementations
//: Protocol with default implementations in extensions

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

//: ## Protocol with Protocol Extensions and Generic Constraints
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
