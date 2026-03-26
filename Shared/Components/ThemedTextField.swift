import SwiftUI

struct ThemedTextField: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @FocusState private var isFocused: Bool

    @Binding var text: String
    let placeholder: String
    let systemImage: String?
    let isSecure: Bool

    init(_ placeholder: String, text: Binding<String>, systemImage: String? = nil, isSecure: Bool = false) {
        self.placeholder = placeholder
        self._text = text
        self.systemImage = systemImage
        self.isSecure = isSecure
    }

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var config: TextFieldStyleConfig { theme.components.textFieldStyle }
    private var typography: ThemeTypography { theme.typography }

    var body: some View {
        HStack(spacing: 8) {
            if let systemImage {
                Image(systemName: systemImage)
                    .foregroundColor(isFocused ? colors.primary : colors.textMuted)
            }
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                }
            }
            .font(typography.bodyFont)
            .foregroundColor(colors.textPrimary)
            .focused($isFocused)
        }
        .padding(config.padding)
        .background(colors.surface)
        .cornerRadius(config.cornerRadius)
        .overlay(
            RoundedRectangle(cornerRadius: config.cornerRadius)
                .stroke(isFocused ? colors.primary : colors.border, lineWidth: isFocused ? config.borderWidth * 2 : config.borderWidth)
        )
        .animation(.easeInOut(duration: 0.2), value: isFocused)
    }
}
