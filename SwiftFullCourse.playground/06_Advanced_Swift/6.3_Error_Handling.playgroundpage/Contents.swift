//: # 6.3 Error Handling
//: ## Basic Error Types
//: Simple error enum

enum MathError: Error {
    case divisionByZero
    case negativeSquareRoot
    case invalidInput
}

func divide(_ a: Double, _ b: Double) throws -> Double {
    if b == 0 {
        throw MathError.divisionByZero
    }
    return a / b
}

func squareRoot(_ number: Double) throws -> Double {
    if number < 0 {
        throw MathError.negativeSquareRoot
    }
    return sqrt(number)
}

//: ## Do-Catch Error Handling
//: Handling errors with do-catch

do {
    let result = try divide(10.0, 2.0)
    print("Division result: \(result)")
} catch MathError.divisionByZero {
    print("Error: Division by zero")
} catch MathError.negativeSquareRoot {
    print("Error: Negative square root")
} catch {
    print("Unknown error: \(error)")
}

//: ## Multiple Error Handling
//: Handling multiple errors

do {
    let result1 = try divide(10.0, 2.0)
    let result2 = try squareRoot(16.0)
    print("Division: \(result1), Square root: \(result2)")
} catch MathError.divisionByZero {
    print("Division by zero error")
} catch MathError.negativeSquareRoot {
    print("Negative square root error")
} catch {
    print("Other error: \(error)")
}

//: ## Error Handling with Optional Try
//: Using try? for optional results

let result1 = try? divide(10.0, 2.0)
let result2 = try? divide(10.0, 0.0)

print("Result 1: \(result1 ?? 0)")
print("Result 2: \(result2 ?? 0)")

//: ## Error Handling with Forced Try
//: Using try! for forced unwrapping

let result3 = try! divide(10.0, 2.0)
print("Forced result: \(result3)")

//: ## Custom Error Types
//: Creating custom error types

enum NetworkError: Error {
    case noConnection
    case timeout
    case serverError(Int)
    case invalidResponse
}

func fetchData() throws -> String {
    // Simulate network request
    let random = Int.random(in: 1...10)
    
    switch random {
    case 1...3:
        throw NetworkError.noConnection
    case 4...6:
        throw NetworkError.timeout
    case 7...8:
        throw NetworkError.serverError(500)
    case 9...10:
        throw NetworkError.invalidResponse
    default:
        return "Data fetched successfully"
    }
}

//: ## Error Handling with Custom Errors
//: Handling custom error types

do {
    let data = try fetchData()
    print("Data: \(data)")
} catch NetworkError.noConnection {
    print("Error: No internet connection")
} catch NetworkError.timeout {
    print("Error: Request timed out")
} catch NetworkError.serverError(let code) {
    print("Error: Server error with code \(code)")
} catch NetworkError.invalidResponse {
    print("Error: Invalid response from server")
} catch {
    print("Unknown error: \(error)")
}

//: ## Error Handling with Associated Values
//: Error types with associated values

enum ValidationError: Error {
    case empty
    case tooShort(Int)
    case tooLong(Int)
    case invalidCharacters(String)
}

func validateName(_ name: String) throws -> String {
    if name.isEmpty {
        throw ValidationError.empty
    }
    
    if name.count < 2 {
        throw ValidationError.tooShort(name.count)
    }
    
    if name.count > 50 {
        throw ValidationError.tooLong(name.count)
    }
    
    if name.contains("@") {
        throw ValidationError.invalidCharacters("@")
    }
    
    return name
}

//: ## Error Handling with Associated Values
//: Handling errors with associated values

do {
    let validName = try validateName("Sokha")
    print("Valid name: \(validName)")
} catch ValidationError.empty {
    print("Error: Name is empty")
} catch ValidationError.tooShort(let length) {
    print("Error: Name is too short (\(length) characters)")
} catch ValidationError.tooLong(let length) {
    print("Error: Name is too long (\(length) characters)")
} catch ValidationError.invalidCharacters(let character) {
    print("Error: Name contains invalid character: \(character)")
} catch {
    print("Unknown error: \(error)")
}

//: ## Error Handling with Throwing Functions
//: Functions that can throw errors

func processFile(_ filename: String) throws -> String {
    if filename.isEmpty {
        throw ValidationError.empty
    }
    
    if !filename.hasSuffix(".txt") {
        throw ValidationError.invalidCharacters("File must have .txt extension")
    }
    
    return "Processing file: \(filename)"
}

//: ## Error Handling with Throwing Functions
//: Handling errors from throwing functions

do {
    let result = try processFile("document.txt")
    print("Result: \(result)")
} catch ValidationError.empty {
    print("Error: Filename is empty")
} catch ValidationError.invalidCharacters(let message) {
    print("Error: \(message)")
} catch {
    print("Unknown error: \(error)")
}

//: ## Error Handling with Error Propagation
//: Propagating errors up the call stack

func processData(_ data: String) throws -> String {
    let processed = try validateName(data)
    return "Processed: \(processed)"
}

func handleData(_ data: String) throws -> String {
    return try processData(data)
}

//: ## Error Handling with Error Propagation
//: Handling propagated errors

do {
    let result = try handleData("Sokha")
    print("Handled data: \(result)")
} catch ValidationError.empty {
    print("Error: Data is empty")
} catch ValidationError.tooShort(let length) {
    print("Error: Data is too short (\(length) characters)")
} catch {
    print("Unknown error: \(error)")
}

//: ## Error Handling with Custom Error Descriptions
//: Custom error descriptions

enum CustomError: Error, LocalizedError {
    case invalidInput
    case networkFailure
    case serverError(Int)
    
    var errorDescription: String? {
        switch self {
        case .invalidInput:
            return "The input provided is invalid"
        case .networkFailure:
            return "Network connection failed"
        case .serverError(let code):
            return "Server error with code: \(code)"
        }
    }
    
    var failureReason: String? {
        switch self {
        case .invalidInput:
            return "Please check your input and try again"
        case .networkFailure:
            return "Please check your internet connection"
        case .serverError:
            return "Please try again later"
        }
    }
}

//: ## Error Handling with Custom Error Descriptions
//: Using custom error descriptions

func performOperation() throws {
    throw CustomError.serverError(500)
}

do {
    try performOperation()
} catch let error as CustomError {
    print("Error: \(error.localizedDescription)")
    print("Reason: \(error.failureReason ?? "Unknown reason")")
} catch {
    print("Unknown error: \(error)")
}

//: ## Error Handling with Error Recovery
//: Recovering from errors

func recoverableOperation() throws -> String {
    let random = Int.random(in: 1...10)
    
    if random <= 3 {
        throw NetworkError.noConnection
    } else if random <= 6 {
        throw NetworkError.timeout
    } else {
        return "Operation successful"
    }
}

func performWithRetry(maxRetries: Int = 3) -> String? {
    for attempt in 1...maxRetries {
        do {
            return try recoverableOperation()
        } catch NetworkError.noConnection {
            print("Attempt \(attempt): No connection, retrying...")
            if attempt == maxRetries {
                print("Max retries reached")
                return nil
            }
        } catch NetworkError.timeout {
            print("Attempt \(attempt): Timeout, retrying...")
            if attempt == maxRetries {
                print("Max retries reached")
                return nil
            }
        } catch {
            print("Attempt \(attempt): Unknown error, retrying...")
            if attempt == maxRetries {
                print("Max retries reached")
                return nil
            }
        }
    }
    return nil
}

//: ## Error Handling with Error Recovery
//: Using error recovery

if let result = performWithRetry() {
    print("Final result: \(result)")
} else {
    print("Operation failed after all retries")
}

//: ## Error Handling with Error Logging
//: Logging errors for debugging

func logError(_ error: Error, context: String) {
    print("Error in \(context): \(error.localizedDescription)")
}

func riskyOperation() throws -> String {
    let random = Int.random(in: 1...10)
    
    if random <= 5 {
        throw NetworkError.serverError(500)
    }
    
    return "Operation successful"
}

do {
    let result = try riskyOperation()
    print("Result: \(result)")
} catch {
    logError(error, context: "riskyOperation")
    print("Operation failed, error logged")
}

//: ## Error Handling with Error Mapping
//: Mapping errors to different types

enum AppError: Error {
    case networkError(NetworkError)
    case validationError(ValidationError)
    case unknown
}

func mapError(_ error: Error) -> AppError {
    if let networkError = error as? NetworkError {
        return .networkError(networkError)
    } else if let validationError = error as? ValidationError {
        return .validationError(validationError)
    } else {
        return .unknown
    }
}

//: ## Error Handling with Error Mapping
//: Using error mapping

do {
    let result = try validateName("")
    print("Result: \(result)")
} catch {
    let appError = mapError(error)
    print("Mapped error: \(appError)")
}
