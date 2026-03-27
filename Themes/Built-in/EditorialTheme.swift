import SwiftUI

struct EditorialTheme: AppTheme {
    let id = "editorial"
    let name = "Editorial"
    let description = "Publication-quality design with strong typographic hierarchy and generous whitespace."

    let colors = ThemeColors(
        background: Color(.sRGB, red: 0.988, green: 0.984, blue: 0.973, opacity: 1),
        surface: Color(.sRGB, red: 1.0, green: 0.997, blue: 0.988, opacity: 1),
        elevated: Color(.sRGB, red: 0.973, green: 0.965, blue: 0.949, opacity: 1),
        primary: Color(.sRGB, red: 0.102, green: 0.102, blue: 0.102, opacity: 1),
        secondary: Color(.sRGB, red: 0.678, green: 0.133, blue: 0.133, opacity: 1),
        accent: Color(.sRGB, red: 0.678, green: 0.133, blue: 0.133, opacity: 1),
        textPrimary: Color(.sRGB, red: 0.102, green: 0.102, blue: 0.102, opacity: 1),
        textSecondary: Color(.sRGB, red: 0.35, green: 0.34, blue: 0.33, opacity: 1),
        textMuted: Color(.sRGB, red: 0.60, green: 0.59, blue: 0.57, opacity: 1),
        border: Color(.sRGB, red: 0.82, green: 0.81, blue: 0.79, opacity: 1),
        success: Color(.sRGB, red: 0.204, green: 0.780, blue: 0.349, opacity: 1),
        warning: Color(.sRGB, red: 1.0, green: 0.584, blue: 0.0, opacity: 1),
        error: Color(.sRGB, red: 0.80, green: 0.10, blue: 0.10, opacity: 1)
    )

    var darkColors: ThemeColors? {
        ThemeColors(
            background: Color(.sRGB, red: 0.09, green: 0.09, blue: 0.08, opacity: 1),
            surface: Color(.sRGB, red: 0.12, green: 0.12, blue: 0.11, opacity: 1),
            elevated: Color(.sRGB, red: 0.16, green: 0.16, blue: 0.15, opacity: 1),
            primary: Color(.sRGB, red: 0.93, green: 0.92, blue: 0.89, opacity: 1),
            secondary: Color(.sRGB, red: 0.90, green: 0.45, blue: 0.45, opacity: 1),
            accent: Color(.sRGB, red: 0.90, green: 0.45, blue: 0.45, opacity: 1),
            textPrimary: Color(.sRGB, red: 0.93, green: 0.92, blue: 0.89, opacity: 1),
            textSecondary: Color(.sRGB, red: 0.70, green: 0.68, blue: 0.65, opacity: 1),
            textMuted: Color(.sRGB, red: 0.48, green: 0.46, blue: 0.43, opacity: 1),
            border: Color(.sRGB, red: 0.28, green: 0.27, blue: 0.25, opacity: 1),
            success: Color(.sRGB, red: 0.30, green: 0.85, blue: 0.45, opacity: 1),
            warning: Color(.sRGB, red: 1.0, green: 0.70, blue: 0.20, opacity: 1),
            error: Color(.sRGB, red: 0.95, green: 0.40, blue: 0.40, opacity: 1)
        )
    }

    let typography = ThemeTypography(
        titleFont: .system(size: 32, weight: .bold, design: .serif),
        headlineFont: .system(size: 22, weight: .semibold, design: .serif),
        bodyFont: .system(size: 17, weight: .regular, design: .serif),
        captionFont: .system(size: 12, weight: .regular, design: .default),
        labelFont: .system(size: 13, weight: .medium, design: .default),
        monoFont: .system(size: 14, weight: .regular, design: .monospaced)
    )

    let layout = ThemeLayout(
        spacingXS: 4, spacingSM: 8, spacingMD: 20, spacingLG: 32, spacingXL: 48,
        cornerRadiusSM: 2, cornerRadiusMD: 4, cornerRadiusLG: 8,
        strokeWidth: 1, shadowRadius: 2, shadowOpacity: 0.06
    )

    let components = ThemeComponents(
        buttonStyle: ButtonStyleConfig(horizontalPadding: 24, verticalPadding: 14, cornerRadius: 2, borderWidth: 1, font: .system(size: 15, weight: .medium)),
        cardStyle: CardStyleConfig(padding: 24, cornerRadius: 4, shadowRadius: 2, borderWidth: 1),
        textFieldStyle: TextFieldStyleConfig(cornerRadius: 2, borderWidth: 1, padding: 14),
        listRowStyle: ListRowStyleConfig(verticalPadding: 14, horizontalPadding: 20, separatorInset: 20)
    )

    let supportsColorScheme = true
}
