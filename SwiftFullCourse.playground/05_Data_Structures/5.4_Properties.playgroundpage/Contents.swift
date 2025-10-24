//: # 5.4 Properties
//: ## Stored Properties
//: Properties that store values

struct Person {
    let name: String        // Constant stored property
    var age: Int           // Variable stored property
    var isStudent: Bool     // Boolean stored property
}

let person = Person(name: "Sokha", age: 25, isStudent: true)
print("Name: \(person.name), Age: \(person.age), Is Student: \(person.isStudent)")

//: ## Computed Properties
//: Properties that calculate values

struct Rectangle {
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

//: ## Computed Properties with Setters
//: Computed properties with getters and setters

struct Temperature {
    var celsius: Double
    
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

var temperature = Temperature(celsius: 20.0)
print("Celsius: \(temperature.celsius)°C")
print("Fahrenheit: \(temperature.fahrenheit)°F")

temperature.fahrenheit = 86.0
print("After setting Fahrenheit: \(temperature.celsius)°C")

//: ## Property Observers
//: Properties that observe value changes

class Counter {
    var count: Int = 0 {
        willSet {
            print("Count will change from \(count) to \(newValue)")
        }
        didSet {
            print("Count changed from \(oldValue) to \(count)")
        }
    }
}

let counter = Counter()
counter.count = 5
counter.count = 10

//: ## Lazy Properties
//: Properties that are computed only when first accessed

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

//: ## Static Properties
//: Properties that belong to the type, not instances

struct MathConstants {
    static let pi = 3.14159
    static let e = 2.71828
    static let goldenRatio = 1.61803
    
    static var calculationCount = 0
    
    static func incrementCalculationCount() {
        calculationCount += 1
    }
}

print("Pi: \(MathConstants.pi)")
print("E: \(MathConstants.e)")
print("Golden Ratio: \(MathConstants.goldenRatio)")

MathConstants.incrementCalculationCount()
print("Calculation count: \(MathConstants.calculationCount)")

//: ## Class Properties
//: Properties that belong to the class

class BankAccount {
    static var interestRate: Double = 0.05
    static var accountCount: Int = 0
    
    let accountNumber: String
    var balance: Double
    
    init(accountNumber: String, initialBalance: Double) {
        self.accountNumber = accountNumber
        self.balance = initialBalance
        BankAccount.accountCount += 1
    }
    
    func calculateInterest() -> Double {
        return balance * BankAccount.interestRate
    }
}

let account1 = BankAccount(accountNumber: "12345", initialBalance: 1000.0)
let account2 = BankAccount(accountNumber: "67890", initialBalance: 2000.0)

print("Account count: \(BankAccount.accountCount)")
print("Interest for account 1: \(account1.calculateInterest())")

//: ## Property Wrappers
//: Custom property behavior

@propertyWrapper
struct Clamped<T: Comparable> {
    private var value: T
    private let range: ClosedRange<T>
    
    init(wrappedValue: T, _ range: ClosedRange<T>) {
        self.range = range
        self.value = min(max(wrappedValue, range.lowerBound), range.upperBound)
    }
    
    var wrappedValue: T {
        get { value }
        set { value = min(max(newValue, range.lowerBound), range.upperBound) }
    }
}

struct GameScore {
    @Clamped(0...100) var score: Int = 0
    @Clamped(0...10) var level: Int = 1
}

var game = GameScore()
game.score = 150  // Will be clamped to 100
game.level = 15   // Will be clamped to 10
print("Score: \(game.score), Level: \(game.level)")

//: ## Property Wrappers with Projected Values
//: Property wrappers with projected values

@propertyWrapper
struct UserDefault<T> {
    let key: String
    let defaultValue: T
    
    init(key: String, defaultValue: T) {
        self.key = key
        self.defaultValue = defaultValue
    }
    
    var wrappedValue: T {
        get {
            UserDefaults.standard.object(forKey: key) as? T ?? defaultValue
        }
        set {
            UserDefaults.standard.set(newValue, forKey: key)
        }
    }
    
    var projectedValue: UserDefault<T> {
        return self
    }
}

struct Settings {
    @UserDefault(key: "username", defaultValue: "Guest")
    var username: String
    
    @UserDefault(key: "isDarkMode", defaultValue: false)
    var isDarkMode: Bool
}

let settings = Settings()
print("Username: \(settings.username)")
print("Is Dark Mode: \(settings.isDarkMode)")

//: ## Property Wrappers with Parameters
//: Property wrappers with parameters

@propertyWrapper
struct Capitalized {
    private var value: String
    
    init(wrappedValue: String) {
        self.value = wrappedValue.capitalized
    }
    
    var wrappedValue: String {
        get { value }
        set { value = newValue.capitalized }
    }
}

struct Person2 {
    @Capitalized var firstName: String
    @Capitalized var lastName: String
    
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
}

let person2 = Person2(firstName: "sokha", lastName: "sophea")
print("Full name: \(person2.fullName)")

//: ## Property Wrappers with Validation
//: Property wrappers with validation

@propertyWrapper
struct ValidatedEmail {
    private var value: String
    
    init(wrappedValue: String) {
        self.value = wrappedValue
        validate()
    }
    
    var wrappedValue: String {
        get { value }
        set {
            value = newValue
            validate()
        }
    }
    
    private func validate() {
        if !value.contains("@") {
            print("Warning: Invalid email format")
        }
    }
}

struct User {
    @ValidatedEmail var email: String
    let name: String
}

let user = User(email: "sokha@example.com", name: "Sokha")
print("User email: \(user.email)")

//: ## Property Wrappers with Caching
//: Property wrappers with caching

@propertyWrapper
struct Cached<T> {
    private var value: T?
    private let compute: () -> T
    
    init(wrappedValue: @escaping @autoclosure () -> T) {
        self.compute = wrappedValue
    }
    
    var wrappedValue: T {
        get {
            if let value = value {
                return value
            }
            let computedValue = compute()
            value = computedValue
            return computedValue
        }
        set {
            value = newValue
        }
    }
}

struct ExpensiveCalculation {
    @Cached var result: Int = {
        print("Performing expensive calculation...")
        return (1...1000000).reduce(0, +)
    }()
}

let calculation = ExpensiveCalculation()
print("First access: \(calculation.result)")
print("Second access: \(calculation.result)")

//: ## Property Wrappers with Thread Safety
//: Property wrappers with thread safety

@propertyWrapper
struct ThreadSafe<T> {
    private var value: T
    private let queue = DispatchQueue(label: "ThreadSafe", attributes: .concurrent)
    
    init(wrappedValue: T) {
        self.value = wrappedValue
    }
    
    var wrappedValue: T {
        get {
            return queue.sync { value }
        }
        set {
            queue.async(flags: .barrier) {
                self.value = newValue
            }
        }
    }
}

struct ThreadSafeCounter {
    @ThreadSafe var count: Int = 0
    
    func increment() {
        count += 1
    }
}

let threadSafeCounter = ThreadSafeCounter()
threadSafeCounter.increment()
print("Thread-safe count: \(threadSafeCounter.count)")
