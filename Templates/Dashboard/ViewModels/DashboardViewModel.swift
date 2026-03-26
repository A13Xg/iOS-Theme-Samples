import SwiftUI
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var stats: [DashboardStat] = []
    @Published var chartData: [ChartDataPoint] = []
    @Published var activityItems: [ActivityItem] = []
    @Published var isLoading: Bool = false
    @Published var isRefreshing: Bool = false

    func load() async {
        isLoading = true
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        stats = DashboardStat.sampleStats
        chartData = ChartDataPoint.weeklyRevenue
        activityItems = ActivityItem.recent
        isLoading = false
    }

    func refresh() async {
        isRefreshing = true
        try? await Task.sleep(nanoseconds: 700_000_000)
        isRefreshing = false
    }
}
