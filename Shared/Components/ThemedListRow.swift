import SwiftUI

struct ThemedListRow: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    let title: String
    let subtitle: String?
    let systemImage: String?
    let iconColor: Color?
    let trailingText: String?
    let showChevron: Bool
    let action: (() -> Void)?

    init(
        title: String,
        subtitle: String? = nil,
        systemImage: String? = nil,
        iconColor: Color? = nil,
        trailingText: String? = nil,
        showChevron: Bool = false,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
        self.iconColor = iconColor
        self.trailingText = trailingText
        self.showChevron = showChevron
        self.action = action
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var config: ListRowStyleConfig { theme.components.listRowStyle }
    private var typography: ThemeTypography { theme.typography }

    var body: some View {
        Button(action: { action?() }) {
            HStack(spacing: 12) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .foregroundColor(iconColor ?? colors.primary)
                        .frame(width: 28, height: 28)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(typography.bodyFont)
                        .foregroundColor(colors.textPrimary)
                    if let subtitle {
                        Text(subtitle)
                            .font(typography.captionFont)
                            .foregroundColor(colors.textSecondary)
                    }
                }
                Spacer()
                if let trailingText {
                    Text(trailingText)
                        .font(typography.captionFont)
                        .foregroundColor(colors.textMuted)
                }
                if showChevron {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(colors.textMuted)
                }
            }
            .padding(.vertical, config.verticalPadding)
            .padding(.horizontal, config.horizontalPadding)
        }
        .buttonStyle(.plain)
    }
}
