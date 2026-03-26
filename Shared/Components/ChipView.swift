import SwiftUI

struct ChipView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    let label: String
    let systemImage: String?
    let isSelected: Bool
    let action: () -> Void

    init(_ label: String, systemImage: String? = nil, isSelected: Bool = false, action: @escaping () -> Void) {
        self.label = label
        self.systemImage = systemImage
        self.isSelected = isSelected
        self.action = action
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 12, weight: .medium))
                }
                Text(label)
                    .font(theme.typography.labelFont)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(isSelected ? colors.primary : colors.surface)
            .foregroundColor(isSelected ? .white : colors.textSecondary)
            .cornerRadius(9999)
            .overlay(
                Capsule()
                    .stroke(isSelected ? colors.primary : colors.border, lineWidth: theme.components.buttonStyle.borderWidth)
            )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }
}
