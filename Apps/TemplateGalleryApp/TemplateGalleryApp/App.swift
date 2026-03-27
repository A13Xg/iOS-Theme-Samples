import SwiftUI

@main
struct TemplateGalleryApp: App {
    @StateObject private var themeManager = ThemeManager.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(themeManager)
                .environment(\.appTheme, themeManager.currentTheme)
                .preferredColorScheme(themeManager.colorSchemeOverride)
        }
    }
}
