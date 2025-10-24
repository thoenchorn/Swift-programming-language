//: # 5.1 Structs
//: ## Basic Struct
//: Simple struct definition

struct Person {
    let name: String
    let age: Int
}

let person = Person(name: "Sokha", age: 25)
print("Name: \(person.name), Age: \(person.age)")

//: ## Struct with Methods
//: Struct with instance methods

struct Rectangle {
    let width: Double
    let height: Double
    
    func area() -> Double {
        return width * height
    }
    
    func perimeter() -> Double {
        return 2 * (width + height)
    }
}

let rectangle = Rectangle(width: 10.0, height: 5.0)
print("Area: \(rectangle.area())")
print("Perimeter: \(rectangle.perimeter())")

//: ## Struct with Mutating Methods
//: Struct with methods that modify properties

struct Counter {
    var count: Int = 0
    
    mutating func increment() {
        count += 1
    }
    
    mutating func decrement() {
        count -= 1
    }
    
    mutating func reset() {
        count = 0
    }
}

var counter = Counter()
print("Initial count: \(counter.count)")

counter.increment()
counter.increment()
print("After incrementing: \(counter.count)")

counter.decrement()
print("After decrementing: \(counter.count)")

counter.reset()
print("After reset: \(counter.count)")

//: ## Struct with Computed Properties
//: Struct with computed properties

struct Circle {
    let radius: Double
    
    var diameter: Double {
        return radius * 2
    }
    
    var area: Double {
        return Double.pi * radius * radius
    }
    
    var circumference: Double {
        return 2 * Double.pi * radius
    }
}

let circle = Circle(radius: 5.0)
print("Radius: \(circle.radius)")
print("Diameter: \(circle.diameter)")
print("Area: \(circle.area)")
print("Circumference: \(circle.circumference)")

//: ## Struct with Property Observers
//: Struct with property observers

struct Temperature {
    var celsius: Double {
        didSet {
            print("Temperature changed from \(oldValue)°C to \(celsius)°C")
        }
        willSet {
            print("Temperature will change to \(newValue)°C")
        }
    }
    
    var fahrenheit: Double {
        get {
            return celsius * 9/5 + 32
        }
        set {
            celsius = (newValue - 32) * 5/9
        }
    }
}

var temperature = Temperature(celsius: 20.0)
print("Celsius: \(temperature.celsius)°C")
print("Fahrenheit: \(temperature.fahrenheit)°F")

temperature.fahrenheit = 86.0
print("After setting Fahrenheit: \(temperature.celsius)°C")

//: ## Struct with Static Properties
//: Struct with static properties and methods

struct MathUtils {
    static let pi = 3.14159
    static let e = 2.71828
    
    static func square(_ number: Double) -> Double {
        return number * number
    }
    
    static func cube(_ number: Double) -> Double {
        return number * number * number
    }
}

print("Pi: \(MathUtils.pi)")
print("E: \(MathUtils.e)")
print("Square of 5: \(MathUtils.square(5))")
print("Cube of 3: \(MathUtils.cube(3))")

//: ## Struct with Initializers
//: Struct with custom initializers

struct Student {
    let name: String
    let age: Int
    let grade: String
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
        self.grade = "A" // Default grade
    }
    
    init(name: String, age: Int, grade: String) {
        self.name = name
        self.age = age
        self.grade = grade
    }
}

let student1 = Student(name: "Sokha", age: 25)
let student2 = Student(name: "Sophea", age: 30, grade: "B")

print("Student 1: \(student1.name), Age: \(student1.age), Grade: \(student1.grade)")
print("Student 2: \(student2.name), Age: \(student2.age), Grade: \(student2.grade)")

//: ## Struct with Nested Types
//: Struct with nested types

struct BankAccount {
    let accountNumber: String
    var balance: Double
    
    enum AccountType {
        case checking
        case savings
        case business
    }
    
    let accountType: AccountType
    
    func deposit(_ amount: Double) -> BankAccount {
        return BankAccount(accountNumber: accountNumber, balance: balance + amount, accountType: accountType)
    }
    
    func withdraw(_ amount: Double) -> BankAccount {
        let newBalance = max(0, balance - amount)
        return BankAccount(accountNumber: accountNumber, balance: newBalance, accountType: accountType)
    }
}

let account = BankAccount(accountNumber: "12345", balance: 1000.0, accountType: .checking)
print("Initial balance: \(account.balance)")

let afterDeposit = account.deposit(500.0)
print("After deposit: \(afterDeposit.balance)")

let afterWithdraw = afterDeposit.withdraw(200.0)
print("After withdrawal: \(afterWithdraw.balance)")

//: ## Struct with Extensions
//: Struct with extensions

struct Point {
    var x: Double
    var y: Double
}

extension Point {
    func distance(from other: Point) -> Double {
        let dx = x - other.x
        let dy = y - other.y
        return sqrt(dx * dx + dy * dy)
    }
    
    mutating func move(by deltaX: Double, deltaY: Double) {
        x += deltaX
        y += deltaY
    }
}

var point1 = Point(x: 0, y: 0)
let point2 = Point(x: 3, y: 4)

print("Distance between points: \(point1.distance(from: point2))")

point1.move(by: 1, deltaY: 1)
print("Point1 after move: (\(point1.x), \(point1.y))")

//: ## Struct with Protocols
//: Struct conforming to protocols

protocol Drawable {
    func draw()
}

struct Square: Drawable {
    let side: Double
    
    func draw() {
        print("Drawing a square with side \(side)")
    }
}

let square = Square(side: 5.0)
square.draw()

//: ## Struct with Generic Parameters
//: Struct with generic parameters

struct Container<T> {
    var items: [T] = []
    
    mutating func add(_ item: T) {
        items.append(item)
    }
    
    func get(at index: Int) -> T? {
        return index < items.count ? items[index] : nil
    }
    
    var count: Int {
        return items.count
    }
}

var stringContainer = Container<String>()
stringContainer.add("Hello")
stringContainer.add("World")
print("String container: \(stringContainer.items)")

var intContainer = Container<Int>()
intContainer.add(1)
intContainer.add(2)
intContainer.add(3)
print("Int container: \(intContainer.items)")

//: ## Struct with Value Semantics
//: Struct with value semantics

struct Point2D {
    var x: Double
    var y: Double
}

var pointA = Point2D(x: 1, y: 2)
var pointB = pointA  // Copy, not reference

pointA.x = 10
print("Point A: (\(pointA.x), \(pointA.y))")
print("Point B: (\(pointB.x), \(pointB.y))")  // B is unchanged
