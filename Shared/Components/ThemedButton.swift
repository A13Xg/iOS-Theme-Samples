import SwiftUI

enum ButtonVariant {
    case primary, secondary, destructive, ghost
}

struct ThemedButton: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    let title: String
    let variant: ButtonVariant
    let action: () -> Void

    init(_ title: String, variant: ButtonVariant = .primary, action: @escaping () -> Void) {
        self.title = title
        self.variant = variant
        self.action = action
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var config: ButtonStyleConfig { theme.components.buttonStyle }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(config.font)
                .padding(.horizontal, config.horizontalPadding)
                .padding(.vertical, config.verticalPadding)
                .frame(maxWidth: .infinity)
                .background(backgroundColor)
                .foregroundColor(foregroundColor)
                .cornerRadius(config.cornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: config.cornerRadius)
                        .stroke(borderColor, lineWidth: config.borderWidth)
                )
        }
        .buttonStyle(.plain)
    }

    private var backgroundColor: Color {
        switch variant {
        case .primary: return colors.primary
        case .secondary: return colors.secondary.opacity(0.15)
        case .destructive: return colors.error
        case .ghost: return Color.clear
        }
    }

    private var foregroundColor: Color {
        switch variant {
        case .primary: return .white
        case .secondary: return colors.secondary
        case .destructive: return .white
        case .ghost: return colors.primary
        }
    }

    private var borderColor: Color {
        switch variant {
        case .secondary: return colors.secondary
        case .ghost: return colors.primary
        default: return Color.clear
        }
    }
}
