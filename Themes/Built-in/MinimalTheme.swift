import SwiftUI

struct MinimalTheme: AppTheme {
    let id = "minimal"
    let name = "Minimal"
    let description = "Clean and restrained with generous whitespace and subtle borders."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.973, green: 0.973, blue: 0.973, opacity: 1),
        surface: Color.white,
        elevated: Color.white,
        primary: Color(.sRGB, red: 0.0, green: 0.478, blue: 1.0, opacity: 1),
        secondary: Color(.sRGB, red: 0.557, green: 0.557, blue: 0.576, opacity: 1),
        accent: Color(.sRGB, red: 0.0, green: 0.478, blue: 1.0, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.235, green: 0.235, blue: 0.263, opacity: 0.6),
        textMuted: Color(.sRGB, red: 0.235, green: 0.235, blue: 0.263, opacity: 0.3),
        border: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 0.1),
        success: Color(.sRGB, red: 0.204, green: 0.780, blue: 0.349, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.584, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.231, blue: 0.188, opacity: 1)
    )

    let darkColors: ThemeColors? = ThemeColors(
        background: Color(.sRGB, red: 0.0, green: 0.0, blue: 0.0, opacity: 1),
        surface: Color(.sRGB, red: 0.110, green: 0.110, blue: 0.118, opacity: 1),
        elevated: Color(.sRGB, red: 0.173, green: 0.173, blue: 0.180, opacity: 1),
        primary: Color(.sRGB, red: 0.039, green: 0.518, blue: 1.0, opacity: 1),
        secondary: Color(.sRGB, red: 0.557, green: 0.557, blue: 0.576, opacity: 1),
        accent: Color(.sRGB, red: 0.039, green: 0.518, blue: 1.0, opacity: 1),
        textPrimary: Color.white,
        textSecondary: Color(.sRGB, red: 0.922, green: 0.922, blue: 0.961, opacity: 0.6),
        textMuted: Color(.sRGB, red: 0.922, green: 0.922, blue: 0.961, opacity: 0.3),
        border: Color(.sRGB, red: 1.0, green: 1.0, blue: 1.0, opacity: 0.1),
        success: Color(.sRGB, red: 0.204, green: 0.780, blue: 0.349, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.584, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 1.0, green: 0.231, blue: 0.188, opacity: 1)
    )

    let typography = ThemeTypography(
        titleFont: .system(size: 28, weight: .bold, design: .default),
        headlineFont: .system(size: 20, weight: .semibold, design: .default),
        bodyFont: .system(size: 16, weight: .regular, design: .default),
        captionFont: .system(size: 12, weight: .regular, design: .default),
        labelFont: .system(size: 14, weight: .medium, design: .default),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 4, cornerRadiusMD: 8, cornerRadiusLG: 16,
        strokeWidth: 1, shadowRadius: 4, shadowOpacity: 0.08
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 12, cornerRadius: 8, borderWidth: 1, font: .system(size: 16, weight: .medium)),
        cardStyle: CardStyleConfig(padding: 16, cornerRadius: 12, shadowRadius: 4, borderWidth: 1),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 8, borderWidth: 1, padding: 12),
        listRowStyle: ListRowStyleConfig(verticalPadding: 12, horizontalPadding: 16, separatorInset: 16)
    )

    let supportsColorScheme = true
}
