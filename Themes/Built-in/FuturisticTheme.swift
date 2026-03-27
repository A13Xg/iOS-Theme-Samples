import SwiftUI

struct FuturisticTheme: AppTheme {
    let id = "futuristic"
    let name = "Futuristic"
    let description = "Dark, neon-lit interfaces with glowing accents and sci-fi typography."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.051, green: 0.051, blue: 0.102, opacity: 1),
        surface: Color(.sRGB, red: 0.075, green: 0.075, blue: 0.149, opacity: 1),
        elevated: Color(.sRGB, red: 0.1, green: 0.1, blue: 0.2, opacity: 1),
        primary: Color(.sRGB, red: 0.0, green: 0.937, blue: 1.0, opacity: 1),
        secondary: Color(.sRGB, red: 0.0, green: 1.0, blue: 0.502, opacity: 1),
        accent: Color(.sRGB, red: 0.502, green: 0.0, blue: 1.0, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.9, green: 0.95, blue: 1.0, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.6, green: 0.7, blue: 0.8, opacity: 1),
        textMuted: Color(.sRGB, red: 0.4, green: 0.5, blue: 0.6, opacity: 1),
        border: Color(.sRGB, red: 0.0, green: 0.937, blue: 1.0, opacity: 0.3),
        success: Color(.sRGB, red: 0.0, green: 1.0, blue: 0.502, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.8, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.2, blue: 0.4, opacity: 1)
    )

    var darkColors: ThemeColors? { colors }

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .bold, design: .monospaced),
        headlineFont: .system(size: 20, weight: .semibold, design: .monospaced),
        bodyFont: .system(size: 16, weight: .regular, design: .monospaced),
        captionFont: .system(size: 12, weight: .regular, design: .monospaced),
        labelFont: .system(size: 14, weight: .medium, design: .monospaced),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 2, cornerRadiusMD: 4, cornerRadiusLG: 8,
        strokeWidth: 1, shadowRadius: 16, shadowOpacity: 0.8
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 12, cornerRadius: 4, borderWidth: 1, font: .system(size: 14, weight: .semibold, design: .monospaced)),
        cardStyle: CardStyleConfig(padding: 16, cornerRadius: 4, shadowRadius: 16, borderWidth: 1),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 4, borderWidth: 1, padding: 12),
        listRowStyle: ListRowStyleConfig(verticalPadding: 12, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = false
}
