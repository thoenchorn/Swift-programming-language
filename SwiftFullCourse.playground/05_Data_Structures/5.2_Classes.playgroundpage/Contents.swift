//: # 5.2 Classes
//: ## Basic Class
//: Simple class definition

class Person {
    let name: String
    let age: Int
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

let person = Person(name: "Sokha", age: 25)
print("Name: \(person.name), Age: \(person.age)")

//: ## Class with Properties
//: Class with stored and computed properties

class Rectangle {
    let width: Double
    let height: Double
    
    init(width: Double, height: Double) {
        self.width = width
        self.height = height
    }
    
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

//: ## Class with Methods
//: Class with instance methods

class BankAccount {
    var balance: Double
    let accountNumber: String
    
    init(accountNumber: String, initialBalance: Double) {
        self.accountNumber = accountNumber
        self.balance = initialBalance
    }
    
    func deposit(_ amount: Double) {
        balance += amount
        print("Deposited \(amount). New balance: \(balance)")
    }
    
    func withdraw(_ amount: Double) -> Bool {
        if amount <= balance {
            balance -= amount
            print("Withdrew \(amount). New balance: \(balance)")
            return true
        } else {
            print("Insufficient funds")
            return false
        }
    }
    
    func getBalance() -> Double {
        return balance
    }
}

let account = BankAccount(accountNumber: "12345", initialBalance: 1000.0)
account.deposit(500.0)
account.withdraw(200.0)
print("Final balance: \(account.getBalance())")

//: ## Class with Inheritance
//: Class inheritance

class Vehicle {
    let brand: String
    let year: Int
    
    init(brand: String, year: Int) {
        self.brand = brand
        self.year = year
    }
    
    func start() {
        print("\(brand) vehicle started")
    }
    
    func stop() {
        print("\(brand) vehicle stopped")
    }
}

class Car: Vehicle {
    let numberOfDoors: Int
    
    init(brand: String, year: Int, numberOfDoors: Int) {
        self.numberOfDoors = numberOfDoors
        super.init(brand: brand, year: year)
    }
    
    override func start() {
        print("\(brand) car with \(numberOfDoors) doors started")
    }
    
    func honk() {
        print("Beep beep!")
    }
}

let car = Car(brand: "Toyota", year: 2020, numberOfDoors: 4)
car.start()
car.honk()
car.stop()

//: ## Class with Override
//: Class with method overriding

class Animal {
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    func makeSound() {
        print("\(name) makes a sound")
    }
    
    func move() {
        print("\(name) moves")
    }
}

class Dog: Animal {
    override func makeSound() {
        print("\(name) barks")
    }
    
    override func move() {
        print("\(name) runs")
    }
    
    func fetch() {
        print("\(name) fetches the ball")
    }
}

let dog = Dog(name: "Buddy")
dog.makeSound()
dog.move()
dog.fetch()

//: ## Class with Reference Semantics
//: Class with reference semantics

class Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

let pointA = Point(x: 1, y: 2)
let pointB = pointA  // Reference, not copy

pointA.x = 10
print("Point A: (\(pointA.x), \(pointA.y))")
print("Point B: (\(pointB.x), \(pointB.y))")  // B is also changed

//: ## Class with Deinitializer
//: Class with deinitializer

class FileHandler {
    let filename: String
    
    init(filename: String) {
        self.filename = filename
        print("File \(filename) opened")
    }
    
    deinit {
        print("File \(filename) closed")
    }
    
    func read() {
        print("Reading from \(filename)")
    }
}

func useFile() {
    let file = FileHandler(filename: "document.txt")
    file.read()
    // file will be deallocated when function ends
}

useFile()

//: ## Class with Static Properties
//: Class with static properties and methods

class MathUtils {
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

//: ## Class with Computed Properties
//: Class with computed properties

class Temperature {
    var celsius: Double
    
    init(celsius: Double) {
        self.celsius = celsius
    }
    
    var fahrenheit: Double {
        get {
            return celsius * 9/5 + 32
        }
        set {
            celsius = (newValue - 32) * 5/9
        }
    }
    
    var kelvin: Double {
        get {
            return celsius + 273.15
        }
        set {
            celsius = newValue - 273.15
        }
    }
}

let temperature = Temperature(celsius: 20.0)
print("Celsius: \(temperature.celsius)°C")
print("Fahrenheit: \(temperature.fahrenheit)°F")
print("Kelvin: \(temperature.kelvin)K")

temperature.fahrenheit = 86.0
print("After setting Fahrenheit: \(temperature.celsius)°C")

//: ## Class with Property Observers
//: Class with property observers

class Counter {
    var count: Int = 0 {
        willSet {
            print("Count will change from \(count) to \(newValue)")
        }
        didSet {
            print("Count changed from \(oldValue) to \(count)")
        }
    }
    
    func increment() {
        count += 1
    }
    
    func decrement() {
        count -= 1
    }
}

let counter = Counter()
counter.increment()
counter.increment()
counter.decrement()

//: ## Class with Protocols
//: Class conforming to protocols

protocol Drawable {
    func draw()
}

class Circle: Drawable {
    let radius: Double
    
    init(radius: Double) {
        self.radius = radius
    }
    
    func draw() {
        print("Drawing a circle with radius \(radius)")
    }
}

let circle = Circle(radius: 5.0)
circle.draw()

//: ## Class with Generic Parameters
//: Class with generic parameters

class Container<T> {
    private var items: [T] = []
    
    func add(_ item: T) {
        items.append(item)
    }
    
    func get(at index: Int) -> T? {
        return index < items.count ? items[index] : nil
    }
    
    var count: Int {
        return items.count
    }
    
    func removeAll() {
        items.removeAll()
    }
}

let stringContainer = Container<String>()
stringContainer.add("Hello")
stringContainer.add("World")
print("String container count: \(stringContainer.count)")

let intContainer = Container<Int>()
intContainer.add(1)
intContainer.add(2)
intContainer.add(3)
print("Int container count: \(intContainer.count)")

//: ## Class with Lazy Properties
//: Class with lazy properties

class DataProcessor {
    let data: [Int]
    
    lazy var processedData: [Int] = {
        print("Processing data...")
        return data.map { $0 * 2 }
    }()
    
    init(data: [Int]) {
        self.data = data
    }
}

let processor = DataProcessor(data: [1, 2, 3, 4, 5])
print("Data processor created")
print("Accessing processed data: \(processor.processedData)")

//: ## Class with Access Control
//: Class with access control

class BankAccount2 {
    private var balance: Double
    let accountNumber: String
    
    init(accountNumber: String, initialBalance: Double) {
        self.accountNumber = accountNumber
        self.balance = initialBalance
    }
    
    func deposit(_ amount: Double) {
        balance += amount
    }
    
    func withdraw(_ amount: Double) -> Bool {
        if amount <= balance {
            balance -= amount
            return true
        }
        return false
    }
    
    func getBalance() -> Double {
        return balance
    }
}

let account2 = BankAccount2(accountNumber: "67890", initialBalance: 500.0)
account2.deposit(100.0)
print("Balance: \(account2.getBalance())")
// account2.balance = 1000  // This would cause an error - balance is private
