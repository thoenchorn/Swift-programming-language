//: # 5.3 Enums
//: ## Basic Enum
//: Simple enum definition

enum Direction {
    case north
    case south
    case east
    case west
}

let direction = Direction.north
print("Direction: \(direction)")

//: ## Enum with Raw Values
//: Enum with raw values

enum Planet: Int {
    case mercury = 1
    case venus = 2
    case earth = 3
    case mars = 4
    case jupiter = 5
    case saturn = 6
    case uranus = 7
    case neptune = 8
}

let earth = Planet.earth
print("Earth is planet number \(earth.rawValue)")

//: ## Enum with String Raw Values
//: Enum with string raw values

enum HTTPStatus: String {
    case ok = "200"
    case notFound = "404"
    case serverError = "500"
}

let status = HTTPStatus.ok
print("Status: \(status.rawValue)")

//: ## Enum with Associated Values
//: Enum with associated values

enum Result {
    case success(String)
    case failure(Int)
    case loading
}

let result = Result.success("Data loaded successfully")
let error = Result.failure(404)
let loading = Result.loading

print("Result: \(result)")
print("Error: \(error)")
print("Loading: \(loading)")

//: ## Enum with Methods
//: Enum with instance methods

enum Shape {
    case circle(Double)
    case rectangle(Double, Double)
    case triangle(Double, Double, Double)
    
    func area() -> Double {
        switch self {
        case .circle(let radius):
            return Double.pi * radius * radius
        case .rectangle(let width, let height):
            return width * height
        case .triangle(let a, let b, let c):
            let s = (a + b + c) / 2
            return sqrt(s * (s - a) * (s - b) * (s - c))
        }
    }
    
    func perimeter() -> Double {
        switch self {
        case .circle(let radius):
            return 2 * Double.pi * radius
        case .rectangle(let width, let height):
            return 2 * (width + height)
        case .triangle(let a, let b, let c):
            return a + b + c
        }
    }
}

let circle = Shape.circle(5.0)
let rectangle = Shape.rectangle(10.0, 5.0)
let triangle = Shape.triangle(3.0, 4.0, 5.0)

print("Circle area: \(circle.area())")
print("Rectangle area: \(rectangle.area())")
print("Triangle area: \(triangle.area())")

//: ## Enum with Static Methods
//: Enum with static methods

enum MathOperation {
    case add
    case subtract
    case multiply
    case divide
    
    static func perform(_ operation: MathOperation, on a: Double, and b: Double) -> Double {
        switch operation {
        case .add:
            return a + b
        case .subtract:
            return a - b
        case .multiply:
            return a * b
        case .divide:
            return b != 0 ? a / b : 0
        }
    }
}

let sum = MathOperation.perform(.add, on: 10, and: 5)
let product = MathOperation.perform(.multiply, on: 4, and: 3)
print("Sum: \(sum)")
print("Product: \(product)")

//: ## Enum with Computed Properties
//: Enum with computed properties

enum TemperatureUnit {
    case celsius
    case fahrenheit
    case kelvin
    
    var symbol: String {
        switch self {
        case .celsius:
            return "°C"
        case .fahrenheit:
            return "°F"
        case .kelvin:
            return "K"
        }
    }
    
    var description: String {
        switch self {
        case .celsius:
            return "Celsius"
        case .fahrenheit:
            return "Fahrenheit"
        case .kelvin:
            return "Kelvin"
        }
    }
}

let unit = TemperatureUnit.celsius
print("Unit: \(unit.description) (\(unit.symbol))")

//: ## Enum with Protocols
//: Enum conforming to protocols

protocol Drawable {
    func draw()
}

enum Shape2: Drawable {
    case circle(Double)
    case rectangle(Double, Double)
    
    func draw() {
        switch self {
        case .circle(let radius):
            print("Drawing a circle with radius \(radius)")
        case .rectangle(let width, let height):
            print("Drawing a rectangle with width \(width) and height \(height)")
        }
    }
}

let shape = Shape2.circle(5.0)
shape.draw()

//: ## Enum with Generic Parameters
//: Enum with generic parameters

enum Optional<T> {
    case none
    case some(T)
    
    func map<U>(_ transform: (T) -> U) -> Optional<U> {
        switch self {
        case .none:
            return .none
        case .some(let value):
            return .some(transform(value))
        }
    }
    
    func flatMap<U>(_ transform: (T) -> Optional<U>) -> Optional<U> {
        switch self {
        case .none:
            return .none
        case .some(let value):
            return transform(value)
        }
    }
}

let optionalValue = Optional.some(42)
let doubled = optionalValue.map { $0 * 2 }
print("Optional value: \(optionalValue)")
print("Doubled: \(doubled)")

//: ## Enum with Recursive Cases
//: Enum with recursive cases

enum List<T> {
    case empty
    case node(T, List<T>)
    
    func count() -> Int {
        switch self {
        case .empty:
            return 0
        case .node(_, let tail):
            return 1 + tail.count()
        }
    }
    
    func append(_ value: T) -> List<T> {
        switch self {
        case .empty:
            return .node(value, .empty)
        case .node(let head, let tail):
            return .node(head, tail.append(value))
        }
    }
}

let list = List.empty
let listWithOne = list.append(1)
let listWithTwo = listWithOne.append(2)
print("List count: \(listWithTwo.count())")

//: ## Enum with CaseIterable
//: Enum conforming to CaseIterable

enum Season: CaseIterable {
    case spring
    case summer
    case autumn
    case winter
}

print("All seasons:")
for season in Season.allCases {
    print("- \(season)")
}

//: ## Enum with Custom String Convertible
//: Enum conforming to CustomStringConvertible

enum HTTPMethod: String, CustomStringConvertible {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
    
    var description: String {
        return "HTTP \(rawValue)"
    }
}

let method = HTTPMethod.post
print("Method: \(method)")

//: ## Enum with Equatable
//: Enum conforming to Equatable

enum Color: Equatable {
    case red
    case green
    case blue
    case rgb(Int, Int, Int)
}

let color1 = Color.red
let color2 = Color.rgb(255, 0, 0)
let color3 = Color.rgb(255, 0, 0)

print("Color1 == Color2: \(color1 == color2)")
print("Color2 == Color3: \(color2 == color3)")

//: ## Enum with Hashable
//: Enum conforming to Hashable

enum Status: Hashable {
    case active
    case inactive
    case pending
}

let statuses: Set<Status> = [.active, .inactive, .pending]
print("Statuses: \(statuses)")

//: ## Enum with Codable
//: Enum conforming to Codable

enum Priority: String, Codable {
    case low = "low"
    case medium = "medium"
    case high = "high"
}

let priority = Priority.high
print("Priority: \(priority)")
