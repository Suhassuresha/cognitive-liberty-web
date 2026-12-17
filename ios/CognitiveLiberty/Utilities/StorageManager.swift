import Foundation

/// Lightweight local JSON file persistence manager
final class StorageManager {
    static let shared = StorageManager()
    private init() {}
    
    enum StorageKey: String {
        case goals = "goals.json"
        case futureSelf = "future_self.json"
        case monitoredApps = "monitored_apps.json"
        case interceptionLogs = "interception_logs.json"
        case journalEntries = "journal_entries.json"
    }
    
    private var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    func save<T: Encodable>(_ object: T, forKey key: StorageKey) {
        let fileURL = documentsDirectory.appendingPathComponent(key.rawValue)
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(object)
            try data.write(to: fileURL, options: [.atomic, .completeFileProtection])
        } catch {
            print("Failed to save \(key.rawValue): \(error)")
        }
    }
    
    func load<T: Decodable>(forKey key: StorageKey) -> T? {
        let fileURL = documentsDirectory.appendingPathComponent(key.rawValue)
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return nil }
        
        do {
            let data = try Data(contentsOf: fileURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Failed to load \(key.rawValue): \(error)")
            return nil
        }
    }
}
