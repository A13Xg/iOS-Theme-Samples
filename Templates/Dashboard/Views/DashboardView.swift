import SwiftUI

struct DashboardView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var viewModel = DashboardViewModel()

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: layout.spacingMD) {
                    // Stats grid
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: layout.spacingMD) {
                        ForEach(viewModel.isLoading ? DashboardStat.sampleStats : viewModel.stats) { stat in
                            StatCard(stat: stat, isLoading: viewModel.isLoading)
                        }
                    }

                    // Chart placeholder
                    ThemedCard {
                        VStack(alignment: .leading, spacing: layout.spacingSM) {
                            Text("Weekly Revenue")
                                .font(typography.headlineFont)
                                .foregroundColor(colors.textPrimary)
                            if viewModel.isLoading {
                                Rectangle()
                                    .fill(colors.border)
                                    .frame(height: 120)
                                    .cornerRadius(layout.cornerRadiusSM)
                                    .shimmer(isLoading: true)
                            } else {
                                ChartPlaceholderView(data: viewModel.chartData)
                            }
                        }
                    }

                    // Activity feed
                    VStack(alignment: .leading, spacing: layout.spacingSM) {
                        Text("Recent Activity")
                            .font(typography.headlineFont)
                            .foregroundColor(colors.textPrimary)
                            .padding(.horizontal, 4)

                        ForEach(viewModel.isLoading ? ActivityItem.recent : viewModel.activityItems) { item in
                            ActivityRow(item: item, isLoading: viewModel.isLoading)
                        }
                    }
                }
                .padding(layout.spacingMD)
            }
            .background(colors.background.ignoresSafeArea())
            .navigationTitle("Dashboard")
            .refreshable { await viewModel.refresh() }
        }
        .task { await viewModel.load() }
    }
}

private struct StatCard: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let stat: DashboardStat
    let isLoading: Bool

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        ThemedCard {
            VStack(alignment: .leading, spacing: layout.spacingSM) {
                HStack {
                    Image(systemName: stat.systemImage)
                        .foregroundColor(colors.primary)
                    Spacer()
                    Text(stat.change)
                        .font(typography.captionFont)
                        .foregroundColor(stat.isPositive ? colors.success : colors.error)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background((stat.isPositive ? colors.success : colors.error).opacity(0.1))
                        .cornerRadius(4)
                }
                Text(stat.value)
                    .font(typography.titleFont)
                    .foregroundColor(colors.textPrimary)
                Text(stat.title)
                    .font(typography.captionFont)
                    .foregroundColor(colors.textSecondary)
            }
        }
        .shimmer(isLoading: isLoading)
    }
}

private struct ActivityRow: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let item: ActivityItem
    let isLoading: Bool

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        ThemedCard {
            HStack(spacing: layout.spacingMD) {
                Image(systemName: item.systemImage)
                    .font(.system(size: 18))
                    .foregroundColor(item.isPositive ? colors.success : colors.error)
                    .frame(width: 36, height: 36)
                    .background((item.isPositive ? colors.success : colors.error).opacity(0.1))
                    .cornerRadius(layout.cornerRadiusSM)

                VStack(alignment: .leading, spacing: 2) {
                    Text(item.title)
                        .font(typography.labelFont)
                        .foregroundColor(colors.textPrimary)
                    Text(item.description)
                        .font(typography.captionFont)
                        .foregroundColor(colors.textSecondary)
                        .lineLimit(1)
                }
                Spacer()
                Text(item.timestamp.relativeString)
                    .font(typography.captionFont)
                    .foregroundColor(colors.textMuted)
            }
        }
        .shimmer(isLoading: isLoading)
    }
}

private struct ChartPlaceholderView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let data: [ChartDataPoint]

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }

    var maxValue: Double { data.map(\.value).max() ?? 1 }

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            ForEach(data) { point in
                VStack(spacing: 4) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(colors.primary)
                        .frame(height: CGFloat(point.value / maxValue) * 100)
                    Text(point.label)
                        .font(typography.captionFont)
                        .foregroundColor(colors.textMuted)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(height: 130)
        .padding(.top, 8)
    }
}
