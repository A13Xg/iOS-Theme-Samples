import SwiftUI

struct RetroSynthwaveTheme: AppTheme {
    let id = "retro-synthwave"
    let name = "Retro Synthwave"
    let description = "80s-inspired neon palette with dark backgrounds, vivid pinks, and electric purples."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.063, green: 0.024, blue: 0.153, opacity: 1),
        surface: Color(.sRGB, red: 0.094, green: 0.039, blue: 0.212, opacity: 1),
        elevated: Color(.sRGB, red: 0.122, green: 0.055, blue: 0.267, opacity: 1),
        primary: Color(.sRGB, red: 0.988, green: 0.0, blue: 0.604, opacity: 1),
        secondary: Color(.sRGB, red: 0.424, green: 0.114, blue: 0.996, opacity: 1),
        accent: Color(.sRGB, red: 0.0, green: 0.957, blue: 0.953, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.98, green: 0.90, blue: 1.0, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.78, green: 0.67, blue: 0.9, opacity: 1),
        textMuted: Color(.sRGB, red: 0.55, green: 0.45, blue: 0.68, opacity: 1),
        border: Color(.sRGB, red: 0.988, green: 0.0, blue: 0.604, opacity: 0.4),
        success: Color(.sRGB, red: 0.0, green: 0.957, blue: 0.60, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.78, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.18, blue: 0.35, opacity: 1)
    )

    var darkColors: ThemeColors? { colors }

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .heavy, design: .default),
        headlineFont: .system(size: 20, weight: .bold, design: .default),
        bodyFont: .system(size: 16, weight: .regular, design: .default),
        captionFont: .system(size: 12, weight: .regular, design: .default),
        labelFont: .system(size: 14, weight: .semibold, design: .default),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 4, cornerRadiusMD: 8, cornerRadiusLG: 16,
        strokeWidth: 1, shadowRadius: 20, shadowOpacity: 0.7
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 13, cornerRadius: 8, borderWidth: 1, font: .system(size: 16, weight: .bold)),
        cardStyle: CardStyleConfig(padding: 16, cornerRadius: 12, shadowRadius: 20, borderWidth: 1),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 8, borderWidth: 1, padding: 12),
        listRowStyle: ListRowStyleConfig(verticalPadding: 12, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = false
}
