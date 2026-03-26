import Foundation

struct UserProfile: Codable {
    var name: String
    var email: String
    var bio: String
    var avatarInitials: String {
        let parts = name.split(separator: " ")
        if parts.count >= 2 {
            return String(parts[0].prefix(1)) + String(parts[1].prefix(1))
        }
        return String(name.prefix(2)).uppercased()
    }
}

struct NotificationPreferences: Codable {
    var pushEnabled: Bool = true
    var emailDigest: Bool = false
    var marketing: Bool = false
    var soundEnabled: Bool = true
    var badgeEnabled: Bool = true
}

struct AppearancePreferences: Codable {
    var colorSchemeRaw: Int? = nil
}

struct AppSettings: Codable {
    var version: String = "1.0.0"
    var buildNumber: String = "42"
    var privacyPolicyURL: String = "https://example.com/privacy"
    var termsURL: String = "https://example.com/terms"
}
