import SwiftUI
import Combine

@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var profile = UserProfile(name: "Jordan Smith", email: "jordan@example.com", bio: "iOS developer & design enthusiast")
    @Published var notifications = NotificationPreferences()
    @Published var appearance = AppearancePreferences()
    @Published var isEditingProfile: Bool = false
    @Published var showSignOutAlert: Bool = false

    let appSettings = AppSettings()
    let sections: [SettingsSection] = SettingsSection.sampleSections

    func signOut() {
        // In a real app, clear session tokens etc.
    }

    func saveProfile() {
        isEditingProfile = false
        // Persist to UserDefaults/Keychain in real app
    }
}
