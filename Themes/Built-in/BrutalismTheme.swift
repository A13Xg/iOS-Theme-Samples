import SwiftUI

struct BrutalismTheme: AppTheme {
    let id = "brutalism"
    let name = "Brutalism"
    let description = "Raw, high-contrast design with thick borders, sharp edges, and bold typography."

    let colors = ThemeColors(
        background: Color.white,
        surface: Color.white,
        elevated: Color(.sRGB, red: 0.95, green: 0.95, blue: 0.95, opacity: 1),
        primary: Color.black,
        secondary: Color(.sRGB, red: 0.2, green: 0.2, blue: 0.2, opacity: 1),
        accent: Color(.sRGB, red: 1.0, green: 0.2, blue: 0.0, opacity: 1),
        textPrimary: Color.black,
        textSecondary: Color(.sRGB, red: 0.2, green: 0.2, blue: 0.2, opacity: 1),
        textMuted: Color(.sRGB, red: 0.4, green: 0.4, blue: 0.4, opacity: 1),
        border: Color.black,
        success: Color(.sRGB, red: 0.0, green: 0.6, blue: 0.0, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.584, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 0.9, green: 0.0, blue: 0.0, opacity: 1)
    )

    let darkColors: ThemeColors? = ThemeColors(
        background: Color.black,
        surface: Color(.sRGB, red: 0.1, green: 0.1, blue: 0.1, opacity: 1),
        elevated: Color(.sRGB, red: 0.15, green: 0.15, blue: 0.15, opacity: 1),
        primary: Color.white,
        secondary: Color(.sRGB, red: 0.8, green: 0.8, blue: 0.8, opacity: 1),
        accent: Color(.sRGB, red: 1.0, green: 0.3, blue: 0.1, opacity: 1),
        textPrimary: Color.white,
        textSecondary: Color(.sRGB, red: 0.8, green: 0.8, blue: 0.8, opacity: 1),
        textMuted: Color(.sRGB, red: 0.5, green: 0.5, blue: 0.5, opacity: 1),
        border: Color.white,
        success: Color(.sRGB, red: 0.0, green: 0.8, blue: 0.2, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.7, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.2, blue: 0.1, opacity: 1)
    )

    let typography = ThemeTypography(
        titleFont: .system(size: 32, weight: .black, design: .default),
        headlineFont: .system(size: 22, weight: .heavy, design: .default),
        bodyFont: .system(size: 16, weight: .bold, design: .default),
        captionFont: .system(size: 12, weight: .bold, design: .default),
        labelFont: .system(size: 14, weight: .heavy, design: .default),
        monoFont: .system(size: 14, weight: .bold, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 0, cornerRadiusMD: 0, cornerRadiusLG: 0,
        strokeWidth: 3, shadowRadius: 0, shadowOpacity: 0
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 14, cornerRadius: 0, borderWidth: 3, font: .system(size: 16, weight: .black)),
        cardStyle: CardStyleConfig(padding: 16, cornerRadius: 0, shadowRadius: 0, borderWidth: 3),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 0, borderWidth: 3, padding: 12),
        listRowStyle: ListRowStyleConfig(verticalPadding: 14, horizontalPadding: 16, separatorInset: 0)
    )

    let supportsColorScheme = true
}
