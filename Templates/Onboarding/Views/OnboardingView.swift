import SwiftUI

struct OnboardingView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @State private var currentPage: Int = 0
    @State private var isCompleted: Bool = false

    let pages: [OnboardingPage] = OnboardingPage.samplePages
    var onComplete: () -> Void = {}

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        ZStack {
            colors.background.ignoresSafeArea()
            VStack(spacing: 0) {
                // Skip button
                HStack {
                    Spacer()
                    Button("Skip") {
                        onComplete()
                    }
                    .font(typography.labelFont)
                    .foregroundColor(colors.textMuted)
                    .padding()
                }

                // Page content
                TabView(selection: $currentPage) {
                    ForEach(Array(pages.enumerated()), id: \.element.id) { index, page in
                        OnboardingPageView(page: page)
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.3), value: currentPage)

                // Page indicators
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { idx in
                        Circle()
                            .fill(idx == currentPage ? colors.primary : colors.border)
                            .frame(width: idx == currentPage ? 20 : 8, height: 8)
                            .clipShape(Capsule())
                            .animation(.spring(response: 0.3), value: currentPage)
                    }
                }
                .padding(.bottom, layout.spacingLG)

                // CTA button
                ThemedButton(currentPage == pages.count - 1 ? "Get Started" : "Continue") {
                    if currentPage < pages.count - 1 {
                        withAnimation { currentPage += 1 }
                    } else {
                        onComplete()
                    }
                }
                .padding(.horizontal, layout.spacingMD)
                .padding(.bottom, layout.spacingXL)
            }
        }
    }
}

private struct OnboardingPageView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let page: OnboardingPage

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        VStack(spacing: layout.spacingLG) {
            Spacer()
            Image(systemName: page.systemImage)
                .font(.system(size: 80))
                .foregroundColor(colors.primary)
                .padding(layout.spacingXL)
                .background(colors.primary.opacity(0.1))
                .clipShape(Circle())

            VStack(spacing: layout.spacingSM) {
                Text(page.title)
                    .font(typography.titleFont)
                    .foregroundColor(colors.textPrimary)
                    .multilineTextAlignment(.center)

                Text(page.description)
                    .font(typography.bodyFont)
                    .foregroundColor(colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, layout.spacingLG)
            }
            Spacer()
        }
        .padding(layout.spacingMD)
    }
}
