import SwiftUI

enum AppRoute: Hashable {
    case templateDetail(TemplateInfo)
    case themePreview
    case onboarding
    case authentication
    case shopping
    case settings
    case messaging
    case dashboard
}

struct TemplateInfo: Hashable, Identifiable {
    let id: String
    let name: String
    let description: String
    let tags: [String]
    let systemImage: String
    let route: AppRoute

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: TemplateInfo, rhs: TemplateInfo) -> Bool { lhs.id == rhs.id }
}

extension TemplateInfo {
    static let all: [TemplateInfo] = [
        TemplateInfo(id: "onboarding", name: "Onboarding", description: "Paged onboarding with animations and CTA.", tags: ["Onboarding", "Animation", "TabView"], systemImage: "hand.wave.fill", route: .onboarding),
        TemplateInfo(id: "auth", name: "Authentication", description: "Login and sign-up forms with validation.", tags: ["Auth", "Forms", "Validation"], systemImage: "person.crop.circle.fill", route: .authentication),
        TemplateInfo(id: "shopping", name: "Shopping", description: "Product grid/list with search and cart.", tags: ["E-commerce", "Search", "Grid"], systemImage: "bag.fill", route: .shopping),
        TemplateInfo(id: "settings", name: "Settings", description: "Profile, notifications, appearance pickers.", tags: ["Settings", "Profile", "Toggle"], systemImage: "gearshape.fill", route: .settings),
        TemplateInfo(id: "messaging", name: "Messaging", description: "Chat UI with bubbles and typing indicator.", tags: ["Chat", "Realtime", "Keyboard"], systemImage: "bubble.left.and.bubble.right.fill", route: .messaging),
        TemplateInfo(id: "dashboard", name: "Dashboard", description: "Stats cards, charts, and activity feed.", tags: ["Analytics", "Charts", "Cards"], systemImage: "chart.bar.fill", route: .dashboard)
    ]
}

struct AppRouter: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @State private var path = NavigationPath()

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(path: $path)
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .templateDetail(let info):
                        TemplateDetailView(template: info, path: $path)
                    case .themePreview:
                        ThemePreviewView()
                    case .onboarding:
                        OnboardingView(onComplete: { path.removeLast() })
                    case .authentication:
                        AuthenticationView()
                    case .shopping:
                        ShoppingView()
                    case .settings:
                        SettingsView()
                    case .messaging:
                        MessagingView()
                    case .dashboard:
                        DashboardView()
                    }
                }
        }
    }
}
