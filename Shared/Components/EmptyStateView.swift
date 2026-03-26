import SwiftUI

struct EmptyStateView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    let systemImage: String
    let title: String
    let description: String
    let actionTitle: String?
    let action: (() -> Void)?

    init(
        systemImage: String,
        title: String,
        description: String,
        actionTitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.systemImage = systemImage
        self.title = title
        self.description = description
        self.actionTitle = actionTitle
        self.action = action
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        VStack(spacing: layout.spacingLG) {
            Image(systemName: systemImage)
                .font(.system(size: 56))
                .foregroundColor(colors.textMuted)

            VStack(spacing: layout.spacingSM) {
                Text(title)
                    .font(typography.headlineFont)
                    .foregroundColor(colors.textPrimary)
                    .multilineTextAlignment(.center)

                Text(description)
                    .font(typography.bodyFont)
                    .foregroundColor(colors.textSecondary)
                    .multilineTextAlignment(.center)
            }

            if let actionTitle, let action {
                ThemedButton(actionTitle, action: action)
                    .frame(maxWidth: 200)
            }
        }
        .padding(layout.spacingXL)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
