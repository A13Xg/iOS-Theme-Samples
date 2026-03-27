import SwiftUI

struct LoadingView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    let message: String?
    let isOverlay: Bool

    init(message: String? = nil, isOverlay: Bool = false) {
        self.message = message
        self.isOverlay = isOverlay
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }

    var body: some View {
        Group {
            if isOverlay {
                ZStack {
                    Color.black.opacity(0.35).ignoresSafeArea()
                    loadingContent
                        .padding(24)
                        .background(colors.surface)
                        .cornerRadius(theme.layout.cornerRadiusMD)
                        .shadow(color: Color.black.opacity(theme.layout.shadowOpacity), radius: theme.layout.shadowRadius)
                }
            } else {
                loadingContent
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    private var loadingContent: some View {
        VStack(spacing: 12) {
            ProgressView()
                .tint(colors.primary)
                .scaleEffect(1.3)
            if let message {
                Text(message)
                    .font(theme.typography.captionFont)
                    .foregroundColor(colors.textSecondary)
            }
        }
    }
}
