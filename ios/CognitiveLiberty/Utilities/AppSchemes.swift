import Foundation

struct AppSchemeInfo: Hashable {
    let name: String
    let displayName: String
    let urlScheme: String
    let iconName: String
}

struct AppSchemes {
    static let defaults: [AppSchemeInfo] = [
        AppSchemeInfo(name: "instagram", displayName: "Instagram", urlScheme: "instagram://", iconName: "camera.fill"),
        AppSchemeInfo(name: "youtube", displayName: "YouTube", urlScheme: "youtube://", iconName: "play.rectangle.fill"),
        AppSchemeInfo(name: "twitter", displayName: "X (Twitter)", urlScheme: "twitter://", iconName: "bubble.left.and.bubble.right.fill"),
        AppSchemeInfo(name: "x", displayName: "X", urlScheme: "twitter://", iconName: "bubble.left.and.bubble.right.fill"),
        AppSchemeInfo(name: "reddit", displayName: "Reddit", urlScheme: "reddit://", iconName: "ellipsis.message.fill"),
        AppSchemeInfo(name: "tiktok", displayName: "TikTok", urlScheme: "snssdk1233://", iconName: "music.note"),
        AppSchemeInfo(name: "facebook", displayName: "Facebook", urlScheme: "fb://", iconName: "person.2.fill"),
        AppSchemeInfo(name: "snapchat", displayName: "Snapchat", urlScheme: "snapchat://", iconName: "bell.badge.fill")
    ]
    
    // External productive destination schemes
    static let appleNotes = "mobilenotes://"
    static let appleBooks = "ibooks://"
    static let headspace = "headspace://"
    static let calm = "calm://"
    
    static func displayName(for appName: String) -> String {
        defaults.first(where: { $0.name.lowercased() == appName.lowercased() })?.displayName ?? appName.capitalized
    }
    
    static func urlScheme(for appName: String) -> String? {
        defaults.first(where: { $0.name.lowercased() == appName.lowercased() })?.urlScheme
    }
}
