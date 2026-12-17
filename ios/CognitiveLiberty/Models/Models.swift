import Foundation

// MARK: - Goal

struct Goal: Identifiable, Codable, Hashable {
    let id: UUID
    var title: String
    var category: GoalCategory
    var isPrimary: Bool
    var createdAt: Date
    var details: String?
    
    init(id: UUID = UUID(), title: String, category: GoalCategory = .general, isPrimary: Bool = false, createdAt: Date = Date(), details: String? = nil) {
        self.id = id
        self.title = title
        self.category = category
        self.isPrimary = isPrimary
        self.createdAt = createdAt
        self.details = details
    }
}

enum GoalCategory: String, Codable, CaseIterable, Hashable {
    case health = "Health"
    case career = "Career"
    case learning = "Learning"
    case creativity = "Creativity"
    case relationships = "Relationships"
    case fitness = "Fitness"
    case mindfulness = "Mindfulness"
    case finance = "Finance"
    case personalGrowth = "Personal Growth"
    case spirituality = "Spirituality"
    case community = "Community"
    case home = "Home"
    case adventure = "Adventure"
    case general = "General"

    var symbolName: String {
        switch self {
        case .health: return "heart.fill"
        case .career: return "briefcase.fill"
        case .learning: return "book.closed.fill"
        case .creativity: return "paintpalette.fill"
        case .relationships: return "person.2.fill"
        case .fitness: return "figure.run"
        case .mindfulness: return "brain.head.profile"
        case .finance: return "chart.line.uptrend.xyaxis"
        case .personalGrowth: return "sparkles"
        case .spirituality: return "sun.max.fill"
        case .community: return "person.3.fill"
        case .home: return "house.fill"
        case .adventure: return "mountain.2.fill"
        case .general: return "scope"
        }
    }
}

// MARK: - Future Self

struct FutureSelf: Codable {
    var statement: String
    var updatedAt: Date
}

// MARK: - Monitored App

struct MonitoredApp: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var urlScheme: String
    var dailyFreeOpens: Int
    var cooldownMinutes: Int
    
    init(id: UUID = UUID(), name: String, urlScheme: String, dailyFreeOpens: Int = 3, cooldownMinutes: Int = 30) {
        self.id = id
        self.name = name
        self.urlScheme = urlScheme
        self.dailyFreeOpens = dailyFreeOpens
        self.cooldownMinutes = cooldownMinutes
    }
}

// MARK: - Interception Log

struct InterceptionLog: Identifiable, Codable {
    let id: UUID
    var appName: String
    var choice: Choice
    var timestamp: Date
    
    enum Choice: String, Codable {
        case passthrough
        case goBack
        case continueToApp
        case doBetter
    }
    
    init(id: UUID = UUID(), appName: String, choice: Choice, timestamp: Date = Date()) {
        self.id = id
        self.appName = appName
        self.choice = choice
        self.timestamp = timestamp
    }
}

// MARK: - Journal Entry

struct JournalEntry: Identifiable, Codable {
    let id: UUID
    var mood: String
    var alignment: Int        // 1-5
    var note: String
    var date: Date
    var source: Source
    
    enum Source: String, Codable {
        case manual
        case interception
    }
    
    init(id: UUID = UUID(), mood: String = "😊", alignment: Int = 3, note: String = "", date: Date = Date(), source: Source = .manual) {
        self.id = id
        self.mood = mood
        self.alignment = alignment
        self.note = note
        self.date = date
        self.source = source
    }
}
