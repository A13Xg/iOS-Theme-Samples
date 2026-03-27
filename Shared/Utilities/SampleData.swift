import SwiftUI

// MARK: - Onboarding Sample Data
struct OnboardingPage: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let systemImage: String
    let accentColorHex: String
}

extension OnboardingPage {
    static let samplePages: [OnboardingPage] = [
        OnboardingPage(
            title: "Welcome to TemplateGallery",
            description: "Explore beautiful iOS UI templates that adapt to any design style.",
            systemImage: "sparkles",
            accentColorHex: "#007AFF"
        ),
        OnboardingPage(
            title: "10 Unique Themes",
            description: "From minimalist to brutalist, futuristic to organic — find your perfect aesthetic.",
            systemImage: "paintpalette.fill",
            accentColorHex: "#FF2D55"
        ),
        OnboardingPage(
            title: "Ready-to-Use Templates",
            description: "Authentication, shopping, settings, messaging, and more — all fully themed.",
            systemImage: "rectangle.stack.fill",
            accentColorHex: "#34C759"
        ),
        OnboardingPage(
            title: "Start Building",
            description: "Copy the patterns that work for you and ship beautiful apps faster.",
            systemImage: "rocket.fill",
            accentColorHex: "#AF52DE"
        )
    ]
}

// MARK: - Product Sample Data
struct ProductItem: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let price: Double
    let category: String
    let systemImage: String
    var isFavorited: Bool = false
    var rating: Double = 4.5
    var reviewCount: Int = 128
}

extension ProductItem {
    static let sampleProducts: [ProductItem] = [
        ProductItem(name: "Minimal Desk Lamp", description: "Clean geometric form with warm LED lighting", price: 89.00, category: "Lighting", systemImage: "lamp.desk.fill"),
        ProductItem(name: "Ceramic Pour-Over", description: "Hand-thrown ceramic with balanced pour spout", price: 45.00, category: "Kitchen", systemImage: "cup.and.saucer.fill"),
        ProductItem(name: "Wool Throw Blanket", description: "100% merino wool in earth tones", price: 120.00, category: "Home", systemImage: "bed.double.fill"),
        ProductItem(name: "Brass Bookends", description: "Solid brass with oxidized finish", price: 65.00, category: "Decor", systemImage: "books.vertical.fill"),
        ProductItem(name: "Linen Notebook", description: "100 GSM paper with linen cover", price: 28.00, category: "Stationery", systemImage: "book.fill"),
        ProductItem(name: "Oak Serving Board", description: "Hand-oiled solid oak with juice groove", price: 55.00, category: "Kitchen", systemImage: "fork.knife"),
        ProductItem(name: "Glass Terrarium", description: "Geometric glass for air plants", price: 38.00, category: "Garden", systemImage: "leaf.fill"),
        ProductItem(name: "Lava Stone Diffuser", description: "Natural lava stone with essential oil set", price: 42.00, category: "Wellness", systemImage: "flame.fill"),
        ProductItem(name: "Woven Market Bag", description: "Hand-woven cotton in natural hues", price: 32.00, category: "Accessories", systemImage: "bag.fill"),
        ProductItem(name: "Stainless Travel Mug", description: "Double-wall vacuum insulated 16oz", price: 36.00, category: "Kitchen", systemImage: "mug.fill")
    ]

    static let categories = ["All", "Lighting", "Kitchen", "Home", "Decor", "Stationery", "Garden", "Wellness", "Accessories"]
}

// MARK: - Message Sample Data
struct MessageThread: Identifiable {
    let id = UUID()
    let participantName: String
    let participantInitials: String
    var messages: [ChatMessage]
    var lastActivity: Date
    var isOnline: Bool
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let content: String
    let isFromCurrentUser: Bool
    let timestamp: Date
    var isRead: Bool = true
}

extension MessageThread {
    static let sampleThreads: [MessageThread] = [
        MessageThread(
            participantName: "Aria Chen",
            participantInitials: "AC",
            messages: [
                ChatMessage(content: "Hey, did you check out the new theme system?", isFromCurrentUser: false, timestamp: Date().addingTimeInterval(-3600)),
                ChatMessage(content: "Yes! The glassmorphism one looks incredible 🔥", isFromCurrentUser: true, timestamp: Date().addingTimeInterval(-3000)),
                ChatMessage(content: "The brutalism theme is my fav honestly", isFromCurrentUser: false, timestamp: Date().addingTimeInterval(-1800))
            ],
            lastActivity: Date().addingTimeInterval(-1800),
            isOnline: true
        ),
        MessageThread(
            participantName: "Marcus Rivera",
            participantInitials: "MR",
            messages: [
                ChatMessage(content: "Can you review the shopping template PR?", isFromCurrentUser: false, timestamp: Date().addingTimeInterval(-7200)),
                ChatMessage(content: "On it! Will take a look this afternoon", isFromCurrentUser: true, timestamp: Date().addingTimeInterval(-6000))
            ],
            lastActivity: Date().addingTimeInterval(-6000),
            isOnline: false
        )
    ]
}

// MARK: - Dashboard Sample Data
struct DashboardStat: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let change: String
    let isPositive: Bool
    let systemImage: String
}

extension DashboardStat {
    static let sampleStats: [DashboardStat] = [
        DashboardStat(title: "Revenue", value: "$24,580", change: "+12.5%", isPositive: true, systemImage: "dollarsign.circle.fill"),
        DashboardStat(title: "Users", value: "8,492", change: "+3.2%", isPositive: true, systemImage: "person.2.fill"),
        DashboardStat(title: "Orders", value: "1,283", change: "-1.4%", isPositive: false, systemImage: "bag.fill"),
        DashboardStat(title: "Avg. Session", value: "4m 32s", change: "+8.7%", isPositive: true, systemImage: "timer")
    ]
}

// MARK: - Settings Sample Data
struct SettingsSection: Identifiable {
    let id = UUID()
    let title: String
    let items: [SettingsItem]
}

struct SettingsItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String?
    let systemImage: String
    let type: SettingsItemType
}

enum SettingsItemType {
    case navigation, toggle, picker, destructive
}

extension SettingsSection {
    static let sampleSections: [SettingsSection] = [
        SettingsSection(title: "Notifications", items: [
            SettingsItem(title: "Push Notifications", subtitle: "Receive alerts and updates", systemImage: "bell.fill", type: .toggle),
            SettingsItem(title: "Email Digest", subtitle: "Weekly summary emails", systemImage: "envelope.fill", type: .toggle),
            SettingsItem(title: "Marketing", subtitle: "Promotions and offers", systemImage: "megaphone.fill", type: .toggle)
        ]),
        SettingsSection(title: "Appearance", items: [
            SettingsItem(title: "Theme", subtitle: "Change app theme", systemImage: "paintpalette.fill", type: .navigation),
            SettingsItem(title: "Color Scheme", subtitle: "Light, Dark, or Auto", systemImage: "circle.lefthalf.filled", type: .picker)
        ]),
        SettingsSection(title: "Account", items: [
            SettingsItem(title: "Profile", subtitle: "Edit your information", systemImage: "person.fill", type: .navigation),
            SettingsItem(title: "Privacy", subtitle: "Data and permissions", systemImage: "lock.fill", type: .navigation),
            SettingsItem(title: "Sign Out", subtitle: nil, systemImage: "rectangle.portrait.and.arrow.right", type: .destructive)
        ])
    ]
}
