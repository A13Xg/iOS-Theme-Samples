import Foundation

struct ChartDataPoint: Identifiable {
    let id = UUID()
    let label: String
    let value: Double
}

struct ActivityItem: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let systemImage: String
    let timestamp: Date
    let isPositive: Bool
}

extension ChartDataPoint {
    static let weeklyRevenue: [ChartDataPoint] = [
        ChartDataPoint(label: "Mon", value: 3200),
        ChartDataPoint(label: "Tue", value: 4100),
        ChartDataPoint(label: "Wed", value: 3800),
        ChartDataPoint(label: "Thu", value: 5200),
        ChartDataPoint(label: "Fri", value: 6100),
        ChartDataPoint(label: "Sat", value: 4700),
        ChartDataPoint(label: "Sun", value: 3900)
    ]
}

extension ActivityItem {
    static let recent: [ActivityItem] = [
        ActivityItem(title: "New Order #1283", description: "Jordan S. placed an order for $89.00", systemImage: "bag.fill", timestamp: Date().addingTimeInterval(-600), isPositive: true),
        ActivityItem(title: "User Signup", description: "aria.chen@example.com joined", systemImage: "person.badge.plus", timestamp: Date().addingTimeInterval(-1800), isPositive: true),
        ActivityItem(title: "Payment Failed", description: "Order #1279 – card declined", systemImage: "creditcard.fill", timestamp: Date().addingTimeInterval(-3600), isPositive: false),
        ActivityItem(title: "Review Posted", description: "4.8 ★ for 'Ceramic Pour-Over'", systemImage: "star.fill", timestamp: Date().addingTimeInterval(-7200), isPositive: true),
        ActivityItem(title: "Refund Issued", description: "Order #1271 – $45.00 refunded", systemImage: "arrow.uturn.backward", timestamp: Date().addingTimeInterval(-10800), isPositive: false)
    ]
}
