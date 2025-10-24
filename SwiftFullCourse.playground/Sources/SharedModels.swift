//: # Shared Models - ម៉ូដែលរួម
//: ## Common Data Structures - រចនាសម្ព័ន្ធទិន្នន័យរួម
//: ការបង្កើត shared models សម្រាប់ប្រើប្រាស់ក្នុង playground

import Foundation

//: ## User Model - ម៉ូដែលអ្នកប្រើប្រាស់
//: ម៉ូដែលសម្រាប់អ្នកប្រើប្រាស់

struct User: Codable, Equatable, Hashable {
    let id: Int
    var name: String
    var email: String
    var age: Int
    var city: String
    var isActive: Bool
    var createdAt: Date
    
    init(id: Int, name: String, email: String, age: Int, city: String, isActive: Bool = true) {
        self.id = id
        self.name = name
        self.email = email
        self.age = age
        self.city = city
        self.isActive = isActive
        self.createdAt = Date()
    }
    
    // Computed property
    var displayName: String {
        return "\(name) (\(age))"
    }
    
    // Method
    func isAdult() -> Bool {
        return age >= 18
    }
    
    // Mutating method
    mutating func updateProfile(name: String, email: String, city: String) {
        self.name = name
        self.email = email
        self.city = city
    }
}

//: ## Movie Model - ម៉ូដែលភាពយន្ត
//: ម៉ូដែលសម្រាប់ភាពយន្ត

struct Movie: Codable, Equatable, Hashable {
    let id: Int
    var title: String
    var director: String
    var year: Int
    var genre: String
    var rating: Double
    var duration: Int // in minutes
    var isAvailable: Bool
    
    init(id: Int, title: String, director: String, year: Int, genre: String, rating: Double, duration: Int, isAvailable: Bool = true) {
        self.id = id
        self.title = title
        self.director = director
        self.year = year
        self.genre = genre
        self.rating = rating
        self.duration = duration
        self.isAvailable = isAvailable
    }
    
    // Computed property
    var durationString: String {
        let hours = duration / 60
        let minutes = duration % 60
        return "\(hours)h \(minutes)m"
    }
    
    // Method
    func isRecent() -> Bool {
        let currentYear = Calendar.current.component(.year, from: Date())
        return year >= currentYear - 5
    }
    
    // Mutating method
    mutating func updateRating(_ newRating: Double) {
        self.rating = max(0.0, min(10.0, newRating))
    }
}

//: ## Product Model - ម៉ូដែលផលិតផល
//: ម៉ូដែលសម្រាប់ផលិតផល

struct Product: Codable, Equatable, Hashable {
    let id: Int
    var name: String
    var description: String
    var price: Double
    var category: String
    var stock: Int
    var isAvailable: Bool
    
    init(id: Int, name: String, description: String, price: Double, category: String, stock: Int, isAvailable: Bool = true) {
        self.id = id
        self.name = name
        self.description = description
        self.price = price
        self.category = category
        self.stock = stock
        self.isAvailable = isAvailable
    }
    
    // Computed property
    var formattedPrice: String {
        return String(format: "$%.2f", price)
    }
    
    // Method
    func isInStock() -> Bool {
        return stock > 0 && isAvailable
    }
    
    // Mutating method
    mutating func updateStock(_ newStock: Int) {
        self.stock = max(0, newStock)
        self.isAvailable = stock > 0
    }
}

//: ## Order Model - ម៉ូដែលការបញ្ជាទិញ
//: ម៉ូដែលសម្រាប់ការបញ្ជាទិញ

struct Order: Codable, Equatable, Hashable {
    let id: Int
    var userId: Int
    var products: [Product]
    var totalAmount: Double
    var status: OrderStatus
    var createdAt: Date
    var updatedAt: Date
    
    init(id: Int, userId: Int, products: [Product], status: OrderStatus = .pending) {
        self.id = id
        self.userId = userId
        self.products = products
        self.totalAmount = products.reduce(0) { $0 + $1.price }
        self.status = status
        self.createdAt = Date()
        self.updatedAt = Date()
    }
    
    // Computed property
    var itemCount: Int {
        return products.count
    }
    
    // Method
    func isCompleted() -> Bool {
        return status == .completed
    }
    
    // Mutating method
    mutating func updateStatus(_ newStatus: OrderStatus) {
        self.status = newStatus
        self.updatedAt = Date()
    }
}

//: ## Order Status Enum - ការរាប់ស្ថានភាពការបញ្ជាទិញ
//: Enum សម្រាប់ស្ថានភាពការបញ្ជាទិញ

enum OrderStatus: String, Codable, CaseIterable {
    case pending = "pending"
    case processing = "processing"
    case shipped = "shipped"
    case delivered = "delivered"
    case cancelled = "cancelled"
    case completed = "completed"
    
    var displayName: String {
        switch self {
        case .pending:
            return "Pending"
        case .processing:
            return "Processing"
        case .shipped:
            return "Shipped"
        case .delivered:
            return "Delivered"
        case .cancelled:
            return "Cancelled"
        case .completed:
            return "Completed"
        }
    }
    
    var isActive: Bool {
        switch self {
        case .pending, .processing, .shipped:
            return true
        case .delivered, .cancelled, .completed:
            return false
        }
    }
}

//: ## API Response Model - ម៉ូដែលការឆ្លើយតប API
//: ម៉ូដែលសម្រាប់ការឆ្លើយតប API

struct APIResponse<T: Codable>: Codable {
    let success: Bool
    let message: String
    let data: T?
    let error: String?
    let timestamp: Date
    
    init(success: Bool, message: String, data: T? = nil, error: String? = nil) {
        self.success = success
        self.message = message
        self.data = data
        self.error = error
        self.timestamp = Date()
    }
    
    // Static methods for common responses
    static func success<T: Codable>(data: T, message: String = "Success") -> APIResponse<T> {
        return APIResponse(success: true, message: message, data: data)
    }
    
    static func error<T: Codable>(message: String, error: String? = nil) -> APIResponse<T> {
        return APIResponse(success: false, message: message, error: error)
    }
}

//: ## Pagination Model - ម៉ូដែលការបែងចែកទំព័រ
//: ម៉ូដែលសម្រាប់ការបែងចែកទំព័រ

struct Pagination: Codable, Equatable {
    let page: Int
    let limit: Int
    let total: Int
    let totalPages: Int
    let hasNext: Bool
    let hasPrevious: Bool
    
    init(page: Int, limit: Int, total: Int) {
        self.page = page
        self.limit = limit
        self.total = total
        self.totalPages = Int(ceil(Double(total) / Double(limit)))
        self.hasNext = page < totalPages
        self.hasPrevious = page > 1
    }
    
    // Computed property
    var offset: Int {
        return (page - 1) * limit
    }
    
    // Method
    func nextPage() -> Int? {
        return hasNext ? page + 1 : nil
    }
    
    func previousPage() -> Int? {
        return hasPrevious ? page - 1 : nil
    }
}

//: ## Search Result Model - ម៉ូដែលលទ្ធផលស្វែងរក
//: ម៉ូដែលសម្រាប់លទ្ធផលស្វែងរក

struct SearchResult<T: Codable>: Codable {
    let items: [T]
    let pagination: Pagination
    let query: String
    let filters: [String: String]
    
    init(items: [T], pagination: Pagination, query: String, filters: [String: String] = [:]) {
        self.items = items
        self.pagination = pagination
        self.query = query
        self.filters = filters
    }
    
    // Computed property
    var isEmpty: Bool {
        return items.isEmpty
    }
    
    // Method
    func hasResults() -> Bool {
        return !items.isEmpty
    }
}

//: ## Notification Model - ម៉ូដែលការជូនដំណឹង
//: ម៉ូដែលសម្រាប់ការជូនដំណឹង

struct Notification: Codable, Equatable, Hashable {
    let id: Int
    var title: String
    var message: String
    var type: NotificationType
    var isRead: Bool
    var createdAt: Date
    
    init(id: Int, title: String, message: String, type: NotificationType, isRead: Bool = false) {
        self.id = id
        self.title = title
        self.message = message
        self.type = type
        self.isRead = isRead
        self.createdAt = Date()
    }
    
    // Computed property
    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        return formatter.localizedString(for: createdAt, relativeTo: Date())
    }
    
    // Method
    func isRecent() -> Bool {
        let oneDayAgo = Date().addingTimeInterval(-24 * 60 * 60)
        return createdAt > oneDayAgo
    }
    
    // Mutating method
    mutating func markAsRead() {
        self.isRead = true
    }
}

//: ## Notification Type Enum - ការរាប់ប្រភេទការជូនដំណឹង
//: Enum សម្រាប់ប្រភេទការជូនដំណឹង

enum NotificationType: String, Codable, CaseIterable {
    case info = "info"
    case warning = "warning"
    case error = "error"
    case success = "success"
    
    var icon: String {
        switch self {
        case .info:
            return "ℹ️"
        case .warning:
            return "⚠️"
        case .error:
            return "❌"
        case .success:
            return "✅"
        }
    }
    
    var color: String {
        switch self {
        case .info:
            return "blue"
        case .warning:
            return "orange"
        case .error:
            return "red"
        case .success:
            return "green"
        }
    }
}

//: ## Settings Model - ម៉ូដែលការកំណត់
//: ម៉ូដែលសម្រាប់ការកំណត់

struct Settings: Codable, Equatable {
    var theme: String
    var language: String
    var notifications: Bool
    var autoSave: Bool
    var fontSize: Int
    var darkMode: Bool
    
    init(theme: String = "light", language: String = "en", notifications: Bool = true, autoSave: Bool = true, fontSize: Int = 14, darkMode: Bool = false) {
        self.theme = theme
        self.language = language
        self.notifications = notifications
        self.autoSave = autoSave
        self.fontSize = fontSize
        self.darkMode = darkMode
    }
    
    // Computed property
    var displayTheme: String {
        return darkMode ? "Dark" : "Light"
    }
    
    // Method
    func isDefault() -> Bool {
        return theme == "light" && language == "en" && notifications && autoSave && fontSize == 14 && !darkMode
    }
    
    // Mutating method
    mutating func resetToDefaults() {
        self.theme = "light"
        self.language = "en"
        self.notifications = true
        self.autoSave = true
        self.fontSize = 14
        self.darkMode = false
    }
}

//: ## Location Model - ម៉ូដែលទីតាំង
//: ម៉ូដែលសម្រាប់ទីតាំង

struct Location: Codable, Equatable, Hashable {
    let latitude: Double
    let longitude: Double
    var name: String
    var address: String?
    var city: String?
    var country: String?
    
    init(latitude: Double, longitude: Double, name: String, address: String? = nil, city: String? = nil, country: String? = nil) {
        self.latitude = latitude
        self.longitude = longitude
        self.name = name
        self.address = address
        self.city = city
        self.country = country
    }
    
    // Computed property
    var coordinates: String {
        return "\(latitude), \(longitude)"
    }
    
    // Method
    func distance(to other: Location) -> Double {
        let earthRadius = 6371.0 // Earth's radius in kilometers
        let lat1Rad = latitude * .pi / 180
        let lat2Rad = other.latitude * .pi / 180
        let deltaLat = (other.latitude - latitude) * .pi / 180
        let deltaLon = (other.longitude - longitude) * .pi / 180
        
        let a = sin(deltaLat / 2) * sin(deltaLat / 2) +
                cos(lat1Rad) * cos(lat2Rad) *
                sin(deltaLon / 2) * sin(deltaLon / 2)
        let c = 2 * atan2(sqrt(a), sqrt(1 - a))
        
        return earthRadius * c
    }
    
    // Mutating method
    mutating func updateAddress(_ newAddress: String) {
        self.address = newAddress
    }
}

//: ## Usage Examples - ឧទាហរណ៍ការប្រើប្រាស់
//: ឧទាហរណ៍ការប្រើប្រាស់ shared models

// Create sample data
let sampleUser = User(id: 1, name: "Sokha", email: "sokha@example.com", age: 25, city: "Phnom Penh")
let sampleMovie = Movie(id: 1, title: "Inception", director: "Christopher Nolan", year: 2010, genre: "Sci-Fi", rating: 8.8, duration: 148)
let sampleProduct = Product(id: 1, name: "iPhone", description: "Latest iPhone", price: 999.99, category: "Electronics", stock: 10)

// Create sample order
let sampleOrder = Order(id: 1, userId: 1, products: [sampleProduct], status: .pending)

// Create sample API response
let sampleResponse = APIResponse.success(data: sampleUser, message: "User fetched successfully")

// Create sample pagination
let samplePagination = Pagination(page: 1, limit: 10, total: 100)

// Create sample search result
let sampleSearchResult = SearchResult(items: [sampleMovie], pagination: samplePagination, query: "Inception")

// Create sample notification
let sampleNotification = Notification(id: 1, title: "Welcome", message: "Welcome to our app!", type: .success)

// Create sample settings
var sampleSettings = Settings()
sampleSettings.darkMode = true
sampleSettings.fontSize = 16

// Create sample location
let sampleLocation = Location(latitude: 11.5564, longitude: 104.9282, name: "Phnom Penh", city: "Phnom Penh", country: "Cambodia")

print("Shared models created successfully!")
print("Sample user: \(sampleUser.displayName)")
print("Sample movie: \(sampleMovie.title) (\(sampleMovie.durationString))")
print("Sample product: \(sampleProduct.name) - \(sampleProduct.formattedPrice)")
print("Sample order: \(sampleOrder.itemCount) items, status: \(sampleOrder.status.displayName)")
print("Sample response: \(sampleResponse.success ? "Success" : "Error")")
print("Sample pagination: Page \(samplePagination.page) of \(samplePagination.totalPages)")
print("Sample search result: \(sampleSearchResult.hasResults() ? "Found results" : "No results")")
print("Sample notification: \(sampleNotification.title) (\(sampleNotification.timeAgo))")
print("Sample settings: \(sampleSettings.displayTheme) theme, font size: \(sampleSettings.fontSize)")
print("Sample location: \(sampleLocation.name) at \(sampleLocation.coordinates)")
