import SwiftUI

struct CubismTheme: AppTheme {
    let id = "cubism"
    let name = "Cubism"
    let description = "Bold geometric forms with sharp angles, primary colors, and cubist blocking."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.98, green: 0.96, blue: 0.90, opacity: 1),
        surface: Color(.sRGB, red: 1.0, green: 0.98, blue: 0.94, opacity: 1),
        elevated: Color(.sRGB, red: 0.94, green: 0.92, blue: 0.86, opacity: 1),
        primary: Color(.sRGB, red: 0.0, green: 0.27, blue: 0.68, opacity: 1),
        secondary: Color(.sRGB, red: 0.82, green: 0.1, blue: 0.1, opacity: 1),
        accent: Color(.sRGB, red: 0.98, green: 0.76, blue: 0.0, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.05, green: 0.05, blue: 0.1, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.25, green: 0.25, blue: 0.3, opacity: 1),
        textMuted: Color(.sRGB, red: 0.5, green: 0.5, blue: 0.55, opacity: 1),
        border: Color(.sRGB, red: 0.05, green: 0.05, blue: 0.1, opacity: 1),
        success: Color(.sRGB, red: 0.0, green: 0.55, blue: 0.27, opacity: 1),
        warning: Color(.sRGB, red: 0.98, green: 0.76, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 0.82, green: 0.1, blue: 0.1, opacity: 1)
    )

    var darkColors: ThemeColors? {
        ThemeColors(
            background: Color(.sRGB, red: 0.08, green: 0.07, blue: 0.12, opacity: 1),
            surface: Color(.sRGB, red: 0.12, green: 0.11, blue: 0.17, opacity: 1),
            elevated: Color(.sRGB, red: 0.16, green: 0.15, blue: 0.22, opacity: 1),
            primary: Color(.sRGB, red: 0.25, green: 0.55, blue: 1.0, opacity: 1),
            secondary: Color(.sRGB, red: 1.0, green: 0.35, blue: 0.35, opacity: 1),
            accent: Color(.sRGB, red: 1.0, green: 0.85, blue: 0.0, opacity: 1),
            textPrimary: Color.white,
            textSecondary: Color(.sRGB, red: 0.75, green: 0.75, blue: 0.80, opacity: 1),
            textMuted: Color(.sRGB, red: 0.5, green: 0.5, blue: 0.55, opacity: 1),
            border: Color(.sRGB, red: 0.9, green: 0.9, blue: 0.95, opacity: 0.3),
            success: Color(.sRGB, red: 0.2, green: 0.78, blue: 0.35, opacity: 1),
            warning: Color(.sRGB, red: 1.0, green: 0.85, blue: 0.0, opacity: 1),
            error: Color(.sRGB, red: 1.0, green: 0.3, blue: 0.3, opacity: 1)
        )
    }

    let typography = ThemeTypography(
        titleFont: .system(size: 30, weight: .heavy, design: .default),
        headlineFont: .system(size: 22, weight: .bold, design: .default),
        bodyFont: .system(size: 16, weight: .medium, design: .default),
        captionFont: .system(size: 12, weight: .semibold, design: .default),
        labelFont: .system(size: 14, weight: .bold, design: .default),
        monoFont: .system(size: 14, weight: .medium, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 16, spacingLG: 24, spacingXL: 32,
        cornerRadiusSM: 0, cornerRadiusMD: 0, cornerRadiusLG: 0,
        strokeWidth: 2, shadowRadius: 0, shadowOpacity: 0
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 20, verticalPadding: 14, cornerRadius: 0, borderWidth: 2, font: .system(size: 16, weight: .heavy)),
        cardStyle: CardStyleConfig(padding: 16, cornerRadius: 0, shadowRadius: 0, borderWidth: 2),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 0, borderWidth: 2, padding: 12),
        listRowStyle: ListRowStyleConfig(verticalPadding: 12, horizontalPadding: 16, separatorInset: 0)
    )

    let supportsColorScheme = true
}
