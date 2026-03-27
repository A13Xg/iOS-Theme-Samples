import SwiftUI
import Combine

@MainActor
final class ThemeManager: ObservableObject {
    static let shared = ThemeManager()

    @Published private(set) var currentTheme: any AppTheme {
        didSet { saveTheme() }
    }
    @Published var colorSchemeOverride: ColorScheme? {
        didSet { saveColorScheme() }
    }

    let availableThemes: [any AppTheme] = [
        MinimalTheme(),
        BrutalismTheme(),
        FuturisticTheme(),
        CubismTheme(),
        NeumorphismTheme(),
        GlassmorphismTheme(),
        MaterialTheme(),
        RetroSynthwaveTheme(),
        EditorialTheme(),
        NatureOrganicTheme()
    ]

    private init() {
        let savedID = UserDefaults.standard.string(forKey: "selectedThemeID") ?? "minimal"
        let savedScheme = UserDefaults.standard.object(forKey: "colorSchemeOverride") as? Int

        let themes: [any AppTheme] = [
            MinimalTheme(), BrutalismTheme(), FuturisticTheme(),
            CubismTheme(), NeumorphismTheme(), GlassmorphismTheme(),
            MaterialTheme(), RetroSynthwaveTheme(), EditorialTheme(), NatureOrganicTheme()
        ]
        currentTheme = themes.first { $0.id == savedID } ?? MinimalTheme()

        if let raw = savedScheme {
            colorSchemeOverride = raw == 0 ? .light : .dark
        }
    }

    func select(theme: any AppTheme) {
        currentTheme = theme
    }

    private func saveTheme() {
        UserDefaults.standard.set(currentTheme.id, forKey: "selectedThemeID")
    }

    private func saveColorScheme() {
        if let override = colorSchemeOverride {
            UserDefaults.standard.set(override == .light ? 0 : 1, forKey: "colorSchemeOverride")
        } else {
            UserDefaults.standard.removeObject(forKey: "colorSchemeOverride")
        }
    }
}
